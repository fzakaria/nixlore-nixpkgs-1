From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: mullvad-vpn: sync daemon and GUI
Date: Tue, 30 Jun 2026 12:45:10 +0000
Message-ID: <424929.c4843601545@nixpkgs.nixlore.dev>
In-Reply-To: <424929@nixpkgs.nixlore.dev>
References: <424929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424929#issuecomment-4843601545
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current implementation of the `mullvad`s is as follows:
- `pkgs.mullvad`, which is the executable (and friends)  is built from source (`pkgs/applications/networking/mullvad/...`)
- `pkgs.mullvad-vpn`, which is the electron app (+ `pkgs.mullvad`) is built from the `.deb` archive  (`pkgs/by-name/mullvad-vpn/package.nix.`)

In order to sync them, we need to bulid `pkgs.mullvad-vpn` from the same source as `pkgs.mullvad`, so we can do the following: 
```nix
buildNpmPackage (finalAttrs: {
  pname = "mullvad-vpn";
  inherit (mullvad) src version;
 ...
```
This way, updating `pkgs.mullvad` will also update `pkgs.mullvad-vpn`. 

There is work being done to build `pkgs.mullvad-vpn` from source in https://github.com/NixOS/nixpkgs/pull/414831, which i hope will be done soon :)
