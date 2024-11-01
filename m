From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Fri, 01 Nov 2024 08:38:25 +0000
Message-ID: <352621.rc1825585949@nixpkgs.nixlore.dev>
In-Reply-To: <352621.rc1825262491@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev> <352621.rc1825262491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#discussion_r1825585949
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
> @@ -56,38 +53,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        --replace-fail "clang" "${stdenv.cc.targetPrefix}clang"
> -      '';
> +  postPatch = # bash
> +    ''
> +      # aarch64 code is compiled on all targets, which causes our Apple SDK headers to error out.
> +      # Since multilib doesn't work on darwin i dont know of a better way of handling this.
> +      substituteInPlace makefile \
> +      --replace-fail "-arch arm64e" "" \

The scripting addition on aarch64-darwin need arm64e, here is my try https://github.com/azuwis/nixpkgs/commit/2725afe050575d8c463d9d4b0807c78d5556638a, it builds arm64e code, but scripting addition crashes when run.
