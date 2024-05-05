From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM + GNOME crashes after 20 seconds with autologin, systemd initrd, and plymouth enabled.
Date: Sun, 05 May 2024 04:59:44 +0000
Message-ID: <309190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309190
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is relevant because these are the exact conditions of the ISO for https://github.com/NixOS/nixpkgs/pull/291750.

With autologin, systemd initrd, and plymouth all enabled, GNOME has at least a 50% chance of crashing after exactly 20 seconds once automatically logged in.

### Steps To Reproduce
```
  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    displayManager.autoLogin.user = "nixos";
    desktopManager.gnome.enable = true;
  };

  boot = {
    initrd.systemd.enable = true;
    plymouth.enable = true;
  };
```

Once GNOME starts, it will crash 20 seconds later.

### Additional context
I've done quite a bit of debugging on this, and first of all, I've found plymouth isn't *strictly* necessary to trigger this. It just takes it from a negligible chance to at least a 50% chance. I tested it a couple dozen times without plymouth and only saw it once. In that event, it will not need the 20 seconds, for reasons I'll explain next. I've also run the same tests with scripted initrd *many* dozens of times and have never seen it exhibit this bug.

So why does this take 20 seconds?

1. GNOME starts on tty1. Why not tty2? We'll come back to that.
2. 20 seconds later, `getty@tty1.service` starts, and kills the GNOME on tty1.
3. It takes 20 seconds to start `getty@tty1.service` because it is ordered after `plymouth-quit-wait.service`.
4. It takse so long to finish `plymouth-quit-wait.service` because [we disable `plymouth-quit.service` when using GDM](https://github.com/NixOS/nixpkgs/blob/3c7aa07f180ea32026c7c708fcfee6a2448f773a/nixos/modules/services/x11/display-managers/gdm.nix#L216-L223).
5. We do this because GDM calls `plymouth quit` itself at its own deemed appropriate time. However, GDM inserts an arbitrary [20 second delay to do this](https://gitlab.gnome.org/GNOME/gdm/-/blob/46.0/daemon/gdm-manager.c?ref_type=tags#L2015). The commit for that line is 9 years old and references some odd behavior in wayland, and I wouldn't be surprised if there's a better solution nowadays. But I digress.

So TL;DR: GNOME gets killed after 20 seconds because that's when `getty@tty1.service` starts and kills it, and that takes 20 seconds because of an arbitrary timer in GDM that finally quits plymouth.

That would all be fine (except the tty1 bit), if a bit awkward and unnecessary. And that's the way it works with scripted initrd. But the real problem is: **Why is GNOME starting on tty1?** Again, this has been probabilistic in my testing. And when it doesn't fail, GNOME started on tty2. It seems that it all comes down to [this `VT_OPENQRY`](https://gitlab.gnome.org/GNOME/gdm/-/blob/46.0/daemon/gdm-session-worker.c#L2272) call, which inexplicably sets `session_vt` to `1` *sometimes*. I've made this GDM patch, which runs `openvt -w -v` to see what `openvt` thinks is the next available VT.

```diff
diff --git a/daemon/gdm-session-worker.c b/daemon/gdm-session-worker.c
index de3944149..d6e40c9dd 100644
--- a/daemon/gdm-session-worker.c
+++ b/daemon/gdm-session-worker.c
@@ -2263,8 +2263,11 @@ set_up_for_new_vt (GdmSessionWorker *worker)
         }
 
         if (worker->display_is_initial) {
+                g_debug ("GdmSessionWorker: display is initial i guess");
                 session_vt = GDM_INITIAL_VT;
         } else {
+                g_debug ("GdmSessionWorker: no the display is not initial i guess");
+                system("/run/current-system/sw/bin/openvt -w -v -- /run/current-system/sw/bin/echo -n");
 
                 /* Typically VT_OPENQRY is called on /dev/tty0, but we already
                  * have /dev/tty1 open above, so might as well use it.
@@ -2273,6 +2276,7 @@ set_up_for_new_vt (GdmSessionWorker *worker)
                         g_debug ("GdmSessionWorker: couldn't open new VT: %m");
                         goto fail;
                 }
+                g_debug ("GdmSessionWorker: i guess session_vt is %d", session_vt);
         }
 
         worker->session_vt = session_vt;
```

And I get:

```
gdm-autologin][961]: Gdm: GdmSessionWorker: no the display is not initial i guess
gdm-session-worker[968]: openvt: Using VT /dev/tty2
gdm-autologin][961]: Gdm: GdmSessionWorker: i guess session_vt is 1
```

So `openvt` thinks the next available VT is `2`, but immediately after that `VT_OPENQRY` says it's `1`.

There is clearly something about VTs that I'm not understanding. Which isn't surprising because I didn't think I knew much about them to begin with. I am especially confused that systemd stage 1 has anything at all to do with this.

---

For reference, here is the module I've been using to test with.

```nix
{ lib, pkgs, ... }: {
  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    displayManager.gdm.debug = true;
    displayManager.autoLogin.user = "nixos";
    desktopManager.gnome.enable = true;
    desktopManager.gnome.debug = true;
  };

  boot = {
    kernelParams = ["plymouth:debug"];
    plymouth.enable = true;
    initrd.systemd.enable = true;
    initrd.systemd.extraConfig = ''
      StatusUnitFormat=combined
    '';
  };

  systemd.extraConfig = ''
    StatusUnitFormat=combined
  '';
  systemd.user.extraConfig = ''
    StatusUnitFormat=combined
  '';

  systemd.services.collect-data = {
    wantedBy = ["multi-user.target"];
    # The crash is triggered by getty starting
    after = ["getty@tty1.service"];

    # Give a little buffer time for things to finish dying
    serviceConfig.ExecStartPre = "${pkgs.coreutils}/bin/sleep 3";
    path = [pkgs.systemd pkgs.rsync];
    script = ''
      journalctl --flush
      mkdir /collection
      rsync -a /var/log/journal/ /collection/
      rsync -a /var/log/plymouth-debug.log /collection/plymouth-debug.log
      systemd-analyze dump > /collection/systemd-analyze.dump
      systemd-analyze plot > /collection/systemd-analyze.plot.svg
    '';
  };

  environment.systemPackages = [pkgs.lsof];

  virtualisation.vmVariant.virtualisation = {
    memorySize = 8192;
    cores = 8;
    diskSize = 2048;
    qemu.options = ["-monitor" "stdio"];
    forwardPorts = [{ from = "host"; host.port = 2222; guest.port = 22; }];
  };

  users.users.nixos = {
    isNormalUser = true;
    openssh.authorizedKeys.keys = [/* ... */];
    hashedPassword = "";
    extraGroups = ["wheel"];
  };
  users.users.root.openssh.authorizedKeys.keys = [/* ... */];

  documentation.nixos.enable = false;

  services.openssh.enable = true;
  security.sudo.wheelNeedsPassword = false;
}
```

It enables debug logging for GDM, GNOME, and plymouth. It configures systemd to include unit file names in its logs. And it creates a data collection service that waits for `getty@tty1.service` to trigger the crash, and copies the journal, the plymouth log, and some useful `systemd-analyze` output to a directory, which I `rsync` out of the VM for analysis. Run with `nix run -f ./nixos --arg configuration ./vm.nix vm`. I can share the resulting log collections if desired.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309190
