From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 26 Jul 2024 17:18:24 +0000
Message-ID: <311459.rc1693372819@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#discussion_r1693372819
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/nixpkgs-manual/options-doc.nix b/pkgs/data/documentation/nixpkgs-manual/options-doc.nix
> @@ -0,0 +1,32 @@
> +# NB: This file describes the Nixpkgs manual, which happens to use module docs infra originally developed for NixOS.
> +{ lib, nixosOptionsDoc }:
> +
> +let
> +  inherit (lib.strings) hasPrefix removePrefix;
> +
> +  modules = lib.evalModules {
> +    modules = [ ../../../top-level/config.nix ];

We could use dependency injection for this module and for the root path as well. Less predictions would make it more portable.
