From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Sun, 07 Jul 2024 10:52:37 +0000
Message-ID: <325175.rc1667667059@nixpkgs.nixlore.dev>
In-Reply-To: <325175.patch.80e3c2c5d0d2@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev> <325175.patch.80e3c2c5d0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#discussion_r1667667059
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16137,61 +16137,29 @@ with pkgs;
> [...]
> +    llvmPackages_16 = llvmPackagesSet."16";
> +    llvmPackages_17 = llvmPackagesSet."17";
> +
> +    llvmPackages_18 = llvmPackagesSet."18";
> +    clang_18 = llvmPackages_18.clang;
> +    lld_18 = llvmPackages_18.lld;
> +    lldb_18 = llvmPackages_18.lldb;
> +    llvm_18 = llvmPackages_18.llvm;

These look like they're missing from the list of attributes to inherit (and therefore are unused currently?)
