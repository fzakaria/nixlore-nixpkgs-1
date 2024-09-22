From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Reinstate overriding across whole package set
Date: Sun, 22 Sep 2024 17:34:38 +0000
Message-ID: <341855.rc1770600216@nixpkgs.nixlore.dev>
In-Reply-To: <341855.rc1762269265@nixpkgs.nixlore.dev>
References: <341855@nixpkgs.nixlore.dev> <341855.rc1762269265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341855#discussion_r1770600216
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -53,25 +58,29 @@ let
> [...]
> +            inherit
> +              officialRelease
> +              gitRelease
> +              monorepoSrc
> +              version
> +              ;
> +          }
> +          // packageSetArgs # Allow overrides.

> Thanks for testing - can you confirm that the commit on which this is based will build llvmPackages_13? (If not just say and I'll do it when I get a chance)

4f807e8940284ad7925ebd0a0993d2a1791acb2f appears to have the same issue
```
error: build of '/nix/store/4813qnnz6ymba266v0yjas8b8j6faggl-llef-1.2.0.drv', '/nix/store/s3n5dm0s2x57yr18mqrzy8r0j1nvhzi3-lldb-13.0.1.drv' failed
```
