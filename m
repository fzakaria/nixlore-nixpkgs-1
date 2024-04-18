From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Thu, 18 Apr 2024 19:18:03 +0000
Message-ID: <295283.rc1571251557@nixpkgs.nixlore.dev>
In-Reply-To: <295283.patch.abd17828ed64@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.patch.abd17828ed64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1571251557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/plugins/default.nix b/pkgs/development/tools/gauge/plugins/default.nix
> @@ -0,0 +1,12 @@
> +{ lib, pkgs }:
> +lib.makeScope pkgs.newScope (final: {
> +  makeGaugePlugin = final.callPackage ./make-gauge-plugin.nix { };

```suggestion
lib.makeScope pkgs.newScope (final: let
  inherit (final) callPackage;
in {
  makeGaugePlugin = callPackage ./make-gauge-plugin.nix { };
```
I mean like this
