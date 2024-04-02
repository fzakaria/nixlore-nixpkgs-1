From: "stevenewey" <stevenewey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Tue, 02 Apr 2024 11:38:38 +0000
Message-ID: <294032.c2031782763@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2031782763
X-GitHub-Login: stevenewey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this too, and after investigating a bit, I don't think the problem is with the keys. If you don't set the shell, you can SSH in.

`cryptsetup-askpass` (defined [here](https://github.com/NixOS/nixpkgs/blob/04dbb29bbc3a9b795fd05ec748dbde2ef376687a/nixos/modules/system/boot/luksroot.nix#L494)) doesn't seem to be created, ~and also I suspect would be rejected even if it did as an invalid shell, unless added to `/etc/shells`~.

A look at the running processes (with `systemctl status`, `ps` is unavailable) shows how the TTY unlock is being handled in a systemd unit, in my case...
```
systemd-cryptsetup attach nix-disk /dev/disk/by-uuid/478c282a-8823-4049-9c1c-29beda7cfaa2 - discard,no-read-workqueue,no-write-workqueue
```

Running that same command in the SSH session prompts for the passphrase and normal boot resumes. So it looks like there's some work to be done here to add something nicer and/or fix the docs/module when `boot.initrd.systemd.enable` is set.

There also seems to be an issue where if you don't enter the passphrase soon enough on the TTY, systemd goes to emergency mode, and when you do unlock the disk from this point, the system is not able to boot correctly.

Ultimately I'm using a modified version of "[Bcachefs unlocking](https://nixos.wiki/wiki/Remote_disk_unlocking)" to workaround it for my setup...
```nix
  boot.initrd.systemd = let
    askPass = pkgs.writeShellScriptBin "cryptsetup-askpass" ''
      systemd-cryptsetup attach nix-disk /dev/disk/by-uuid/478c282a-8823-4049-9c1c-29beda7cfaa2 - discard,no-read-workqueue,no-write-workqueue
    '';
  in {
    enable = true;
    storePaths = [ "${askPass}/bin/cryptsetup-askpass" ];
    users.root.shell = "${askPass}/bin/cryptsetup-askpass";
```
