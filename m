From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-rocm: fix evaluation error when rocmPackages are built for a specific arch
Date: Fri, 09 May 2025 18:48:08 +0000
Message-ID: <405457.rc2082337838@nixpkgs.nixlore.dev>
In-Reply-To: <405457.rc2082169998@nixpkgs.nixlore.dev>
References: <405457@nixpkgs.nixlore.dev> <405457.rc2082169998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405457#discussion_r2082337838
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -137,12 +137,6 @@ goBuild (finalAttrs: {
>        CFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
>        CXXFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
>      }
> -    // lib.optionalAttrs (enableRocm && (rocmPackages.clr.localGpuTargets or false)) {

The entire block was wrong, the right flag is configured further down as a cmake flag. :sweat_smile: 

HIP_ARCHS was only relevant before ollama moved to cmake
