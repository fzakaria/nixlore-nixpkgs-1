From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGraalvm: fix build on x86_64-darwin
Date: Sat, 30 Nov 2024 21:21:06 +0000
Message-ID: <360254.rc1864558010@nixpkgs.nixlore.dev>
In-Reply-To: <360254.patch.83b526817ad2@nixpkgs.nixlore.dev>
References: <360254@nixpkgs.nixlore.dev> <360254.patch.83b526817ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360254#discussion_r1864558010
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -118,13 +120,23 @@ let
> [...]
> +          "-EDEVELOPER_DIR"
> +          "-EDEVELOPER_DIR_FOR_BUILD"
> +          "-EDEVELOPER_DIR_FOR_TARGET"
>            "-ELOCALE_ARCHIVE"
> +          "-EMACOSX_DEPLOYMENT_TARGET"
> +          "-EMACOSX_DEPLOYMENT_TARGET_FOR_BUILD"
> +          "-EMACOSX_DEPLOYMENT_TARGET_FOR_TARGET"
> +          "-ENIX_APPLE_SDK_VERSION"

Please add those variables behind a `lib.optionals stdenv.hostPlarform.isDarwin`.
