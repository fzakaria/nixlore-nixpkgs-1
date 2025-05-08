From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtg: replace imp with importlib
Date: Thu, 08 May 2025 15:26:20 +0000
Message-ID: <405285.patch.819ae16601e1@nixpkgs.nixlore.dev>
In-Reply-To: <405285@nixpkgs.nixlore.dev>
References: <405285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405285/commits/819ae16601e1c65d161a7df04bf6df8ae274e441
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtg/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gt/gtg/package.nix b/pkgs/by-name/gt/gtg/package.nix
index ea9a67cfd284..9bed610db19c 100644
--- a/pkgs/by-name/gt/gtg/package.nix
+++ b/pkgs/by-name/gt/gtg/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   meson,
   python3Packages,
   ninja,
@@ -28,6 +29,14 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-O8qBD92P2g8QrBdMXa6j0Ozk+W80Ny5yk0KNTy7ekfE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "replace-imp-with-importlib.patch";
+      url = "https://github.com/getting-things-gnome/gtg/commit/568a00a3296d12cf3b2846c59bc99d13ecba7d47.patch";
+      hash = "sha256-i3F638ZGiKfSxVUZm6rzzPRpcIHLOO9dgV0SzNLSroI=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
