From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: split outputs, better platform support, and general cleanup.
Date: Fri, 08 Nov 2024 02:09:48 +0000
Message-ID: <293962.rc1833605943@nixpkgs.nixlore.dev>
In-Reply-To: <293962.r2422543744@nixpkgs.nixlore.dev>
References: <293962@nixpkgs.nixlore.dev> <293962.r2422543744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293962#discussion_r1833605943
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -169,68 +187,105 @@ stdenv.mkDerivation (self: {
> [...]
>          )
> -      ''} >> deps/yara/CMakeLists.txt
> +      ' >> deps/yara/CMakeLists.txt
> +
> +      # yara: to support building retdec with ninja
> +      substituteInPlace deps/yara/CMakeLists.txt \
> +        --replace-fail '$'{YARA_CONFIGURE_ARGS} ' ''${YARA_CONFIGURE_ARGS} --disable-dependency-tracking' \
> +        --replace-fail '$'{YARA_MAKE_PROGRAM} $(command -v make)

What does this do if we’re using Ninja to build?
