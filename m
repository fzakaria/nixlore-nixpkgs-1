From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix_workspace
Date: Tue, 22 Oct 2024 13:21:40 +0000
Message-ID: <348868.c2429273888@nixpkgs.nixlore.dev>
In-Reply-To: <348868@nixpkgs.nixlore.dev>
References: <348868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348868#issuecomment-2429273888
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 Of course as written that would cause infrec, writing something like `a = final.a.override...` would inherently be infrec. The infrec was because of not including the previous line:

```
citrix_workspace = prev.citrix_workspace.override {
```

The intention here is only to overlay the citrix package, not libvorbis overall.
In fact since we are only touching one package, and it's not part of any NixOS module that lacks a package option, we don't need an overlay, and can override directly at point-of-use:

```nix
{ lib, pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.citrix_workspace.override {
      libvorbis = pkgs.libvorbis.override {
        libogg = pkgs.libogg.overrideAttrs (prevAttrs: {
          cmakeFlags = (prevAttrs.cmakeFlags or []) ++ [
            (lib.cmakeBool "BUILD_SHARED_LIBS" true)
          ];
        });
      };
    })
  ];
}
```
