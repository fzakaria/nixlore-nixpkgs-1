From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Mon, 15 Apr 2024 16:36:33 +0000
Message-ID: <295283.rc1566107111@nixpkgs.nixlore.dev>
In-Reply-To: <295283.rc1566035041@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.rc1566035041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1566107111
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/plugins/default.nix b/pkgs/development/tools/gauge/plugins/default.nix
> @@ -0,0 +1,12 @@
> +{ lib, pkgs }:
> +lib.makeScope pkgs.newScope (final: {
> +  makeGaugePlugin = final.callPackage ./make-gauge-plugin.nix { };
> +  dotnet = final.callPackage ./dotnet { };

Imho there is no problem being explicit here.

however `with` is bad.
