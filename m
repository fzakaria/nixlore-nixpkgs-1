From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lz4: use CMake to build
Date: Sun, 09 Jun 2024 13:07:10 +0000
Message-ID: <318512.rc1632290743@nixpkgs.nixlore.dev>
In-Reply-To: <318512.patch.216e8c8ce764@nixpkgs.nixlore.dev>
References: <318512@nixpkgs.nixlore.dev> <318512.patch.216e8c8ce764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318512#discussion_r1632290743
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -22,38 +32,17 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ lib.optional stdenv.hostPlatform.isMinGW "TARGET_OS=MINGW"
> -    ++ lib.optional stdenv.hostPlatform.isLinux "TARGET_OS=Linux"
> -    ;
> +  cmakeDir = "../build/cmake";
> +  cmakeBuildDir = "build-dist";
>  
>    doCheck = false; # tests take a very long time
>    checkTarget = "test";

I think we could add:
```suggestion
  passthru.tests = {
    version = testers.testVersion {
      package = finalAttrs.finalPackage;
      version = "v${finalAttrs.version}";
    };
    pkg-config = testers.hasPkgConfigModules {
      package = finalAttrs.finalPackage;
      moduleNames = [ "liblz4" ];
    };
  };
```
