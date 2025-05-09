From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-rocm: fix evaluation error when rocmPackages are built for a specific arch
Date: Fri, 09 May 2025 17:36:52 +0000
Message-ID: <405457.rc2082169998@nixpkgs.nixlore.dev>
In-Reply-To: <405457.patch.ac5c65a71ae8@nixpkgs.nixlore.dev>
References: <405457@nixpkgs.nixlore.dev> <405457.patch.ac5c65a71ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405457#discussion_r2082169998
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

Does this whole block need to be removed? Couldn't the condition just be changed?

``` nix
(enableRocm && (rocmPackages.clr.localGpuTargets or null != null))
```
