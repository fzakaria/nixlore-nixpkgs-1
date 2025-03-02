From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] sddm hangs on boot with message `Started session c1 of User sddm`
Date: Sun, 02 Mar 2025 10:32:34 +0000
Message-ID: <385679.c2692665935@nixpkgs.nixlore.dev>
In-Reply-To: <385679@nixpkgs.nixlore.dev>
References: <385679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385679#issuecomment-2692665935
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shucks, kmscon was the cause for mine on the machine I am testing on. I will continue on the other thread about it. Good luck to you all. gdm didn't work either in my case...
I would suggest trying to replicate this with a minimal config and add relevant theming, display manager, and tty related configs incrementally (or use specialisations to disable certain options, make sure that  `boot.loader.configurationLimit = null` until it stops happening.

An example of what I did:

```nix
  boot.loader.systemd-boot.configurationLimit = lib.mkForce null;
  specialisation = {
    mainkern.configuration = {boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;};
    nokmscon.configuration = {services.kmscon.enable = lib.mkForce false;};
    gdm.configuration = {
      services.displayManager.sddm.enable = lib.mkForce false;
      services.xserver.displayManager.gdm.enable = true;
    };
  };
```

just out of curiousity, does `journalctl -xu display-manager.service` output something along the lines of 
```
systemd: Started Display Manager.
░░ Subject: A start job for unit display-manager.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit display-manager.service has finished successfully.
░░ 
░░ The job identifier is 407.
sddm: Initializing...
sddm: Starting...
sddm: Logind interface found
sddm: Adding new display...
sddm: Loaded empty theme configuration
sddm: Using VT 7
sddm: Display server started.
sddm: Socket server starting...
sddm: Socket server started.
sddm: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/[SNIP]/theme.conf"
sddm: Greeter starting...
sddm-helper: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
sddm-helper: [PAM] Starting...
sddm-helper: [PAM] Authenticating...
sddm-helper: [PAM] returning.
sddm: Greeter session started successfully
sddm: Auth: sddm-helper exited successfully
sddm: Greeter stopped. SDDM::Auth::HELPER_SUCCESS
systemd: Stopping Display Manager...
sddm: Signal received: SIGTERM
sddm: Socket server stopping...
sddm: Socket server stopped.
systemd: display-manager.service: Deactivated successfully.
systemd: Stopped Display Manager.
```
