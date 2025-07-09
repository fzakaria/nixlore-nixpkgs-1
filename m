From: "wheatfox" <wheatfox17@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecc: add llvm in inputs to fix cross compilation error
Date: Wed, 09 Jul 2025 12:32:09 +0000
Message-ID: <423765.patch.3660a34361da@nixpkgs.nixlore.dev>
In-Reply-To: <423765@nixpkgs.nixlore.dev>
References: <423765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423765/commits/3660a34361dadb67c4abef03c9eebf31f539580c
X-GitHub-Login: enkerewpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ec/ecc/package.nix b/pkgs/by-name/ec/ecc/package.nix
index 147d3944581f..7851b80d863f 100644
--- a/pkgs/by-name/ec/ecc/package.nix
+++ b/pkgs/by-name/ec/ecc/package.nix
@@ -24,6 +24,10 @@ let
       fetchSubmodules = true;
     };
 
+    nativeBuildInputs = [
+      llvmPackages.llvm
+    ];
+
     buildInputs = [
       llvmPackages.libllvm
       elfutils
