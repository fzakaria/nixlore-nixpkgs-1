From: "kacperwyczawski" <kacperwyczawski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: localsend
Date: Wed, 27 Dec 2023 08:19:11 +0000
Message-ID: <276774.c1870062026@nixpkgs.nixlore.dev>
In-Reply-To: <276774@nixpkgs.nixlore.dev>
References: <276774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276774#issuecomment-1870062026
X-GitHub-Login: kacperwyczawski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
kacper in nixos🔒 on  main took 3s 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


kacper in nixos🔒 on  main took 2s 
❯ sudo nixos-rebuild switch
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/72bjd7x50y8f95hsvjhnbphjk5xgcykd-localsend-1.12.0-dart-deps-list.json.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/xmirdp6khwp3caxkf1wg6pp5l2fj5rx0-source
       > source root is source/app
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Resolving dependencies...
       > ! permission_handler_windows 0.1.2 from git https://github.com/localsend/permission_handler_windows_noop.git at fc09b7 (overridden)
       > Got dependencies!
       > Running phase: buildPhase
       > The Flutter SDK is not available.
       For full logs, run 'nix log /nix/store/72bjd7x50y8f95hsvjhnbphjk5xgcykd-localsend-1.12.0-dart-deps-list.json.drv'.
error: 1 dependencies of derivation '/nix/store/vlmrbmpdh0siizgr5mh2pcmqs26dcs7x-localsend-1.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8x7h9gn7gb293jf9kx14ilvnlr1w3kj3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ncf46mbbwm44vwvf32m5z5qlc2vs4sm7-nixos-system-nixos-24.05.20231224.5f64a12.drv' failed to build
```
Still failing :confused: 

*Edit:* When I use `nix run nixpkgs#localsend` it works correctly. Maybe I'm doing something wrong?
