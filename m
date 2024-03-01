From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 01 Mar 2024 22:25:30 +0000
Message-ID: <287852.rc1509635422@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509635422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -0,0 +1,146 @@
> [...]
> +let
> +  inherit (lib) optional optionals optionalString;
> +  # missing from lib/strings
> +  escapeNixString = s: lib.escape [ "$" ] (builtins.toJSON s);
> +  toFactorArgs = x: lib.concatStringsSep " " (map escapeNixString x);
> +  defaultLibs = optionals enableDefaults (
> +    [ libogg libvorbis openal openssl pcre udis86 zlib ] ++
> +    (optionals guiSupport [

nit: the ( are not required here
