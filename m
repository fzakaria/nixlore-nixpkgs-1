From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: don't use vendored libs in tests
Date: Wed, 13 Nov 2024 15:40:25 +0000
Message-ID: <355345.rc1840631073@nixpkgs.nixlore.dev>
In-Reply-To: <355345.patch.8a258b2751a0@nixpkgs.nixlore.dev>
References: <355345@nixpkgs.nixlore.dev> <355345.patch.8a258b2751a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355345#discussion_r1840631073
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
> @@ -39,11 +48,13 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "BUILD_JPIP" jpipLibSupport)
> +    (lib.cmakeBool "BUILD_JPIP_SERVER" jpipServerSupport)
>      "-DBUILD_VIEWER=OFF"
>      "-DBUILD_JAVA=OFF"
> -    (mkFlag doCheck "BUILD_TESTING")
> +    "-DJPYLYZER_EXECUTABLE=${lib.getExe' jpylyzer "jpylyzer"}"
> +    "-DOPJ_DATA_ROOT=../../data"
> +    (lib.cmakeBool "BUILD_TESTING" doCheck)

`BUILD_TESTING` is automatically set, no need to do it ourselves.
