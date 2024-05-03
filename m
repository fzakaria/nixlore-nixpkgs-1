From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Fri, 03 May 2024 01:19:51 +0000
Message-ID: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In gnome runs fine, in KDE plasma there are a couple problems:
- Unable to open file explorer when pressing "+", crashes with  error `no gsettings schemas are installed on the system`
- Unable to add account, getting error `TLS/SSL support not available; install glib-networking`

### Steps To Reproduce
Run `onedriver-launcher` in a pure shell:
`nix-shell -p onedriver --pure --run onedriver-launcher`, use the `+` and try to use it

OR

1. have plasma installed and no other desktop environment:
```nix
services.xserver.enable = true;
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
```
2. Install onedriver from nixpkgs (with home manager for example:)
```nix
    home.packages = with pkgs; [ onedriver ];
```
3. run `onedriver-launcher` and press the `+` button to add a folder.

### Expected behavior
No errors

### Additional context

we're missing the inputs `glib-networking` and `wrapGAppsHook`. `wrapGAppsHook` should fix the gsettings schemas error ([related issue](https://github.com/NixOS/nixpkgs/issues/181500)).  The `TLS/SSL support not available; install glib-networking` error requires env variable `GIO_EXTRA_MODULES`, we should probably wrap `onedriver` as explained [here](https://github.com/NixOS/nixpkgs/issues/72579#issuecomment-549085457).

Quick and dirty way to make it work now, without wrapping, is adding those dependencies and adding the `GIO_EXTRA_MODULES` variable to the whole system:
1. add `glib-networking` and `wrapGAppsHook` to buildInputs and nativeBuildInputs respectively. (not sure which one for either):
```nix
# Derivation, not a module!
{ buildGoModule
, fetchFromGitHub
, lib
, pkg-config
, webkitgtk
, glib
, fuse
, installShellFiles
, glib-networking
, wrapGAppsHook
}:
let
  pname = "onedriver";
  version = "0.13.0-2";

  src = fetchFromGitHub {
    owner = "jstaf";
    repo = "onedriver";
    rev = "v${version}";
    hash = "sha256-Bcjgmx9a4pTRhkzR3tbOB6InjvuH71qomv4t+nRNc+w=";
  };
in
buildGoModule {
  inherit pname version src;
  vendorHash = "sha256-OOiiKtKb+BiFkoSBUQQfqm4dMfDW3Is+30Kwcdg8LNA=";

  nativeBuildInputs = [ wrapGAppsHook pkg-config installShellFiles ];
  buildInputs = [ glib-networking webkitgtk glib fuse ];

  ldflags = [ "-X github.com/jstaf/onedriver/cmd/common.commit=v${version}" ];

  subPackages = [
    "cmd/onedriver"
    "cmd/onedriver-launcher"
  ];

  postInstall = ''
    echo "Running postInstall"
    install -Dm644 ./resources/onedriver.svg $out/share/icons/onedriver/onedriver.svg
    install -Dm644 ./resources/onedriver.png $out/share/icons/onedriver/onedriver.png
    install -Dm644 ./resources/onedriver-128.png $out/share/icons/onedriver/onedriver-128.png

    install -Dm644 ./resources/onedriver.desktop $out/share/applications/onedriver.desktop

    mkdir -p $out/share/man/man1
    installManPage ./resources/onedriver.1

    substituteInPlace $out/share/applications/onedriver.desktop \
      --replace "/usr/bin/onedriver-launcher" "$out/bin/onedriver-launcher" \
      --replace "/usr/share/icons" "$out/share/icons"
  '';

  meta = with lib; {
    description = "A network filesystem for Linux";
    longDescription = ''
      onedriver is a network filesystem that gives your computer direct access to your files on Microsoft OneDrive.
      This is not a sync client. Instead of syncing files, onedriver performs an on-demand download of files when
      your computer attempts to use them. onedriver allows you to use files on OneDrive as if they were files on
      your local computer.
    '';
    inherit (src.meta) homepage;
    license = licenses.gpl3Plus;
    maintainers = [ maintainers.massimogengarelli ];
    platforms = platforms.linux;
  };
}
```
2. Add to the nixOS configuration the location of the `GIO_EXTRA_MODULES` variable:
```nix
environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.glib-networking.out}/lib/gio/modules" ]; # needed for now for onedriver
```
We should create a `programs.onedriver` option eventually ahahha

This is my configuration for the onedriver user service:
```nix
    home.packages = with pkgs; [
      myOnedriver
      # onedriver
      # glib-networking
    ];

    # Automount Onedriver
    systemd.user.services = let
      wrapperDir = "/run/wrappers/";
    in {

      #"onedriver@mnt-hdd\\x2dbtrfs-Yeshey-OneDriver" = {
      "onedriver@home-yeshey-OneDriver" = {

        Unit = {
          Description = "onedriver";
        };

        Service = {
          ExecStart = "${pkgs.onedriver}/bin/onedriver ${cfg.onedriverFolder}";
          ExecStopPost = "${wrapperDir}/bin/fusermount -uz ${cfg.onedriverFolder}";
          Restart = "on-abnormal";
          RestartSec = "3";
          RestartForceExitStatus = "2";
        };

        Install = {
          WantedBy = [ "graphical-session.target" ];
        };
      };
    };
```
### Notify maintainers
@massix

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.88, NixOS, 23.11 (Tapir), 23.11.20240501.0638fe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixpkgs"`
 - channels(yeshey): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308666
