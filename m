From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antlr4.runtime.cpp: fix paths in generated cmakefile
Date: Fri, 01 Nov 2024 11:58:32 +0000
Message-ID: <281477.rc1825740910@nixpkgs.nixlore.dev>
In-Reply-To: <281477.patch.692825b539b5@nixpkgs.nixlore.dev>
References: <281477@nixpkgs.nixlore.dev> <281477.patch.692825b539b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281477#discussion_r1825740910
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
> @@ -96,6 +96,18 @@ let
> [...]
> +          # v4.9 has a bug where the files are not installed
> +          (builtins.compareVersions version "4.10" != -1
> +          || builtins.compareVersions version "4.9" == -1)
> +          ''
> +            subdir="antlr4${lib.optionalString (builtins.compareVersions version "4.8" != 0) "-runtime"}"
> +            substituteInPlace $out/lib/cmake/$subdir/antlr4-runtime-config.cmake \
> +              --replace $dev/include/antlr4-runtime $\{PACKAGE_PREFIX_DIR}/include/antlr4-runtime \
> +              --replace $\{PACKAGE_PREFIX_DIR}/lib $out/lib

```suggestion
              --replace-fail $dev/include/antlr4-runtime $\{PACKAGE_PREFIX_DIR}/include/antlr4-runtime \
              --replace-fail $\{PACKAGE_PREFIX_DIR}/lib $out/lib
```
