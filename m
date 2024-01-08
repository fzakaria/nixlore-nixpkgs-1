From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang6Stdenv, clang-tools_6, clang_6, lld_6, lldb_6, llvm_6: remove
Date: Mon, 08 Jan 2024 19:37:04 +0000
Message-ID: <279581.rc1445241244@nixpkgs.nixlore.dev>
In-Reply-To: <279581.rc1445233935@nixpkgs.nixlore.dev>
References: <279581@nixpkgs.nixlore.dev> <279581.rc1445233935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279581#discussion_r1445241244
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -593,9 +595,12 @@ mapAliases ({
> [...]
>    linux_testing_bcachefs = throw "'linux_testing_bcachefs' has been removed, please use 'linux_testing', or any other linux kernel with bcachefs support";
>  
> +  lld_6 = throw "lld_6 has been removed from nixpkgs"; # Added 2024-01-08
>    lld_7 = throw "lld_7 has been removed from nixpkgs"; # Added 2023-11-19
> +  lldb_6 = throw "lldb_6 has been removed from nixpkgs"; # Added 2024-01-08
>    lldb_7 = throw "lldb_7 has been removed from nixpkgs"; # Added 2023-11-19
>    llvmPackages_7 = throw "llvmPackages_7 has been removed from nixpkgs"; # Added 2023-11-19
> +  llvm_6 = throw "llvm_7 has been removed from nixpkgs"; # Added 2023-11-19

Good catch! Thank you! Fixed as:

```diff
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -603 +603 @@ mapAliases ({
-  llvm_6 = throw "llvm_7 has been removed from nixpkgs"; # Added 2023-11-19
+  llvm_6 = throw "llvm_6 has been removed from nixpkgs"; # Added 2024-01-08
```
