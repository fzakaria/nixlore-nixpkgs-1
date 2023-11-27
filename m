From: "MrScriptX" <MrScriptX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading the kernel wipes sudo and su pam.d files
Date: Mon, 27 Nov 2023 08:17:50 +0000
Message-ID: <270373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270373
X-GitHub-Login: MrScriptX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When upgrading the kernel to version 6.6 or 6.5, it becomes impossible to su or sudo. Both command will fail without prompting for password. Or, in some other case, sudo will throw a : `sudo: account validation failure, is your account locked?`. 

While digging a bit, I found that two files (maybe more, I haven't checked yet) were wiped : `/etc/pam.d/sudo` and `/etc/pam.d/su`. I am not sure if the files are wiped or if nix fails to write to it, but no errors are to be reported from `nixos-rebuild` command.

A temporary fix to this issue is to write manually the files content to the nix configuration file as follow : 

```
security.pam.services.sudo.text = pkgs.lib.mkDefault( ''
original content
of the file
'' ); 

security.pam.services.su.text = pkgs.lib.mkDefault( ''
original content
of the file
'' ); 
```
But this seems like a bad fix because if this file was ever to be updated, the change would have to be reported back in the config file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `config.boot.kernelPackages = pkgs.kernelPackages_latest;` to `/etc/nixos/configuration.nix`
2. run `nixos-rebuild boot` or `nixos-rebuild switch` (while being root user if you don't want to be locked out of root permission).
3. try to sudo (using `sudo -v` for example). It should fail.
4. try to su. It should fail with` su: Authentification failed`
5. If you are root user, run` less /etc/pam.d/su` and `less /etc/pam.d/sudo`. Both file should be empty.

### Expected behavior
`/etc/pam.d/sudo` and `/etc/pam.d/su` should not be modified after a nixos-rebuild.

### Additional context
I haven't tried on older kernel packages that are deprecated, but seeing that two versions (6.6.x & 6.5.x) returns the same issue, there is a high probability that it is not a version specific issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270373
