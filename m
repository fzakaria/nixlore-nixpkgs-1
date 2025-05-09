From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-rocm: fix evaluation error when rocmPackages are built for a specific arch
Date: Fri, 09 May 2025 19:11:09 +0000
Message-ID: <405457.rc2082365866@nixpkgs.nixlore.dev>
In-Reply-To: <405457.rc2082169998@nixpkgs.nixlore.dev>
References: <405457@nixpkgs.nixlore.dev> <405457.rc2082169998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405457#discussion_r2082365866
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -137,12 +137,6 @@ goBuild (finalAttrs: {
>        CFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
>        CXXFLAGS = "-Wno-c++17-extensions -I${rocmPath}/include";
>      }
> -    // lib.optionalAttrs (enableRocm && (rocmPackages.clr.localGpuTargets or false)) {

I see; thank you for the fix!
