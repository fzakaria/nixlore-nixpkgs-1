From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecc: fails to compile test file
Date: Mon, 10 Mar 2025 11:29:51 +0000
Message-ID: <388518.c2710272536@nixpkgs.nixlore.dev>
In-Reply-To: <388518@nixpkgs.nixlore.dev>
References: <388518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388518#issuecomment-2710272536
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you test if adding this to the package fixes this?
```patch
From 129b293542a7f2854dfa63730c68b36dde1e4e92 Mon Sep 17 00:00:00 2001
From: oluceps <secinia@outlook.com>
Date: Mon, 10 Mar 2025 19:29:13 +0800
Subject: [PATCH] +

---
 pkgs/by-name/ec/ecc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ec/ecc/package.nix b/pkgs/by-name/ec/ecc/package.nix
index 147d3944581f..89ae011fe22b 100644
--- a/pkgs/by-name/ec/ecc/package.nix
+++ b/pkgs/by-name/ec/ecc/package.nix
@@ -63,6 +63,11 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-KfYCC+TJbmjHrV46LoshD+uXcaBVMKk6+cN7TZKKYp4=";
   };
 
+  hardeningDisable = [
+    "stackprotector"
+    "zerocallusedregs"
+  ];
+
   sourceRoot = "${src.name}/compiler/cmd";
 
   useFetchCargoVendor = true;
-- 
2.48.1
```
