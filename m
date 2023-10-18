From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop-beta .desktop entry broken
Date: Wed, 18 Oct 2023 15:16:45 +0000
Message-ID: <261854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261854
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `Exec` field of the `.desktop` entry of `signal-desktop-beta` contains an invalid value. The path to the binary and the first argumet are quoted. As a result, the whole quoted part is interpreted as executable and is thus not found.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install signal-desktop-beta on NixOS for your user
```nix
  users.users.<your-username> = {
    packages = with pkgs; [
      signal-desktop-beta
    ];
  };
```
3. Inspect the .desktop entry: `cat /etc/profiles/per-user/<your-username>/share/applications/signal-desktop-beta.desktop| grep Exec`
4. It contains an invalid value for the field `Exec`:
```
Exec="/nix/store/vfq708s0bxb3cha8qnng4hjymmvm2jhk-signal-desktop-beta-6.33.0-beta.1/bin/signal-desktop --use-tray-icon-beta" --no-sandbox %U
```
### Expected behavior
The `Exec` field of the `.desktop` file should have no quotes. Here is a working example from the package `signal-desktop`:
```
Exec=/nix/store/z5a9j1fmbaq51407pp8p0cyqgqxzg8l5-signal-desktop-6.32.0/bin/signal-desktop --use-tray-icon --no-sandbox %U
```
### Additional context
I am on nixpkgs stable (pinned with `niv`) at the following revision: https://github.com/NixOS/nixpkgs/archive/898cb2064b6e98b8c5499f37e81adbdf2925f7c5.tar.gz

### Notify maintainers

@Mic92 @equirosa @urandom2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261854
