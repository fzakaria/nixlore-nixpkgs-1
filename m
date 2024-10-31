From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Thu, 31 Oct 2024 22:57:07 +0000
Message-ID: <352621.rc1825262491@nixpkgs.nixlore.dev>
In-Reply-To: <352621.patch.af9131fa6de1@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev> <352621.patch.af9131fa6de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#discussion_r1825262491
X-GitHub-Login: emilazy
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

Are you sure about this one? Since `ptrauth.h` is used I imagine it might be necessary for AArch64.
