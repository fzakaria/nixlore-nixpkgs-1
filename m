From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Fri, 07 Jun 2024 07:57:11 +0000
Message-ID: <317900.rc1630801762@nixpkgs.nixlore.dev>
In-Reply-To: <317900.rc1630684187@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.rc1630684187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1630801762
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch b/pkgs/development/compilers/julia/patches/1.10/0001-hardcode-macos-SDK.patch
> @@ -0,0 +1,27 @@
> [...]
> ++++ b/base/Makefile
> +@@ -89,8 +89,8 @@ else
> + 	@echo "const DARWIN_FRAMEWORK = false" >> $@
> + endif
> + ifeq ($(OS), Darwin)
> +-	@echo "const MACOS_PRODUCT_VERSION = \"$(shell sw_vers -productVersion)\"" >> $@
> +-	@echo "const MACOS_PLATFORM_VERSION = \"$(shell xcrun --show-sdk-version)\"" >> $@
> ++	@echo "const MACOS_PRODUCT_VERSION = \"14.1.2\"" >> $@

This is what LLVM build has in `default.nix`:

```nix
     + (if lib.versionAtLeast release_version "16" then ''
    substituteInPlace unittests/TargetParser/Host.cpp \
      --replace '/usr/bin/sw_vers' "${(builtins.toString darwin.DarwinTools) + "/bin/sw_vers" }"
  '' else ''
    substituteInPlace unittests/Support/Host.cpp \
      --replace '/usr/bin/sw_vers' "${(builtins.toString darwin.DarwinTools) + "/bin/sw_vers" }"
  '') + optionalString (lib.versionAtLeast release_version "16") ''
```
