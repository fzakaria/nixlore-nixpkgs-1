From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bcc/bpftrace: use default llvmPackages
Date: Tue, 14 May 2024 05:43:10 +0000
Message-ID: <311566.patch.27e5b8e6ec24@nixpkgs.nixlore.dev>
In-Reply-To: <311566@nixpkgs.nixlore.dev>
References: <311566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311566/commits/27e5b8e6ec24509b457a4332e60793d0e1e7e52c
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In practice, that is llvmPackages_16 -> llvmPackages_17.

This doesn't seem to bring anything useful, but we shouldn't pull in
an older llvm version for no reason as that'll increase system closure
size

Back when we set a specific version the default linux version was very
old and having a more modern version brought in some candies, but it
doesn't seem to be as true now clang supports bpf well.

Conversely the latest llvm 18 isn't supported yet by the latest release
of bpftrace, but it works with bcc's, and bpftrace master also has
support so it won't be far behind: the nixos default version shouldn't
break, so let's use it.
---
 pkgs/top-level/all-packages.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32ad40e71986..9298ee38b43a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18318,14 +18318,6 @@ with pkgs;
 
   bpftools = callPackage ../os-specific/linux/bpftools { };
 
-  bcc = callPackage ../by-name/bc/bcc/package.nix {
-    llvmPackages = llvmPackages_16;
-  };
-
-  bpftrace = callPackage ../by-name/bp/bpftrace/package.nix {
-    llvmPackages = llvmPackages_16;
-  };
-
   bpm-tools = callPackage ../tools/audio/bpm-tools { };
 
   byacc = callPackage ../development/tools/parsing/byacc { };
