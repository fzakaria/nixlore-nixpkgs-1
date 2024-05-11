From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/xserver: remove duplicate display-manager.script declaration
Date: Sat, 11 May 2024 20:41:09 +0000
Message-ID: <310926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310926
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/6be2bfcc32d5ee203acf3b85354f5028c8bb50eb 
introduced a duplication of:
```nix
systemd.services.display-manager.script = lib.mkIf (config.systemd.services.display-manager.enable == true) cfg.execCmd;
``` 
```bash
$ rg -F 'mkIf (config.systemd.services.display-manager.enable == true)'
nixos/modules/services/display-managers/default.nix
220:      script = lib.mkIf (config.systemd.services.display-manager.enable == true) cfg.execCmd;

nixos/modules/services/x11/xserver.nix
732:        script = mkIf (config.systemd.services.display-manager.enable == true) "${config.services.displayManager.execCmd}";
```

This duplicates the `systemd.services.systemctl.display-manager.script` contents
```bash
$ cat /nix/store/f7zxggsi49mj0hkqfk8sz0hav3j73va7-unit-script-display-manager-start/bin/display-manager-start
#!/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash
set -e
export PATH=/nix/store/if4msrv8s77qadm4rjkxxjhap0bxrr9v-lightdm-1.32.0/sbin:$PATH
exec /nix/store/if4msrv8s77qadm4rjkxxjhap0bxrr9v-lightdm-1.32.0/sbin/lightdm

export PATH=/nix/store/if4msrv8s77qadm4rjkxxjhap0bxrr9v-lightdm-1.32.0/sbin:$PATH
exec /nix/store/if4msrv8s77qadm4rjkxxjhap0bxrr9v-lightdm-1.32.0/sbin/lightdm
```

CC: @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310926
base-commit: 642ead7c2d2bc9aef6c916d560a50ace11b3aa45
