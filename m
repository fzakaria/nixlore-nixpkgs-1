From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 23:46:21 +0000
Message-ID: <335342.rc1720854331@nixpkgs.nixlore.dev>
In-Reply-To: <335342.patch.2e702d07bbf4@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev> <335342.patch.2e702d07bbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#discussion_r1720854331
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -115,7 +115,9 @@ let
>          runCommand "test-nix-fallback-paths-version-equals-nix-stable" {
>            paths = lib.concatStringsSep "\n" (builtins.attrValues (import ../../../../nixos/modules/installer/tools/nix-fallback-paths.nix));
>          } ''
> -          if [[ "" != $(grep -v 'nix-${pkg.version}$' <<< "$paths") ]]; then
> +          # NOTE: name may contain cross compilation details between the pname
> +          #       and version this is permitted thanks to ([^-]*-)*
> +          if [[ "" != $(grep -vE 'nix-([^-]*-)*${lib.strings.replaceStrings ["."] ["\\."] pkg.version}$' <<< "$paths") ]]; then

The comment is a bit helpful, but it would be better to extract a few locals here. This combination of Nix, Bash, and regular expressions is quite the stew.
