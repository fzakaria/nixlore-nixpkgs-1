From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:30:47 +0000
Message-ID: <346043.rc1786907601@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786255738@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786255738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786907601
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -540,6 +540,23 @@ let
> [...]
> +          # This is needed by newer SDKs (14+).
> +          ++ lib.optional (lib.versionOlder (lib.versions.major metadata.release_version) "17") (fetchpatch {
> +            name = "clang-darwin-An-OS-version-preprocessor-define.patch";
> +            url = "https://github.com/llvm/llvm-project/commit/c8e2dd8c6f490b68e41fe663b44535a8a21dfeab.patch?full_index=1";
> +            includes = [ "lib/Basic/Targets/OSTargets.cpp" ];
> +            stripLen = 1;
> +            hash = "sha256-Vs32kql7N6qtLqc12FtZHURcbenA7+N3E/nRRX3jdig=";
> +          })

We can remove these once no versions of LLVM older than LLVM 17 are in nixpkgs.
