From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 22:04:49 +0000
Message-ID: <370949.rc1903159399@nixpkgs.nixlore.dev>
In-Reply-To: <370949.patch.f106f7099527@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev> <370949.patch.f106f7099527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#discussion_r1903159399
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -98,6 +99,7 @@ let
>        commaSepList = lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) attrset));
>      in
>      lib.withFeatureAs (commaSepList != "") featureName commaSepList;
> +  stdenv = if args.stdenv.cc.isGNU then args.gcc13Stdenv else args.stdenv;

It does not look like anything more elaborate than `-Wno-error=incompatible-pointer-types` would be required to fix compilation, which is far preferable to pinning the old GCC. However, upstream has already fixed these issues in e.g. https://github.com/arakiken/mlterm/commit/3d38b723e0e4a6dd434af2d49aca53890982a828 and https://github.com/arakiken/mlterm/commit/821a5563cc9794bb344bdbc83207a173c1a2b83f. So let’s just apply the patches instead.
