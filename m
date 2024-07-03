From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: pkgs/build-support/make-desktopitem always writes .desktop file
Date: Wed, 03 Jul 2024 15:36:58 +0000
Message-ID: <324368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324368
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A .desktop file gets always written, even if home.xdg.desktopEntries.<name>.type is set to "Directory".

### Steps To Reproduce
Steps to reproduce the behavior:
1. create xdg .directory entry in home-manager .e.g like so:
```nix
xdg.desktopEntries.beef_directory = {
    name = "BeEF";
    genericName = "";
    type = "Directory";
    icon = "kali-system-services-trans";
  };
```
2. get an error because the written file is a .desktop file and not a .directory file
```bash
error: A definition for option `home-manager.users.pascal.xdg.desktopEntries.beef_directory.terminal' is not of type `boolean'. Definition values:
       - In `/nix/store/k370rl843ihks49g0kn6mhzsw8llrs4y-source/home-manager/modules/desktop-files.nix': null
root@redflake:~/red-flake-nix/ > git add *                                                                       
root@redflake:~/red-flake-nix/ > nixos-rebuild --install-bootloader switch --flake '/root/red-flake-nix#redflake'
building the system configuration...
error: builder for '/nix/store/dc1zn0lr3rfqjvrs24i7aq97y9wmnzji-beef_directory.desktop.drv' failed with exit code 1;
       last 2 log lines:
       > /nix/store/jzisgxlpk1f30bx0phb3dlyrcppnawlb-beef_directory.desktop/share/applications/beef_directory.desktop: error: key "Terminal" is present in group "Desktop Entry", but the type is "Directory" while this key is only valid for type "Application"
       > /nix/store/jzisgxlpk1f30bx0phb3dlyrcppnawlb-beef_directory.desktop/share/applications/beef_directory.desktop: error: file is of type "Directory", but filename does not have a .directory extension
       For full logs, run 'nix log /nix/store/dc1zn0lr3rfqjvrs24i7aq97y9wmnzji-beef_directory.desktop.drv'.
```
### Expected behavior
xdg.desktopEntries is supposed to write a .directory file instead of a .desktop file

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-cachyos, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/g83ji892byw4wd81rmb14v69yrhq408s-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324368
