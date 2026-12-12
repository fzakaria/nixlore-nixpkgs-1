From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lemon-graph: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:08:18 +0000
Message-ID: <601300.patch.d7d2622c33f0@nixpkgs.nixlore.dev>
In-Reply-To: <601300@nixpkgs.nixlore.dev>
References: <601300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601300/commits/d7d2622c33f0b529a7cc0b829e400e3d6fed8c26
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemon-graph/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lemon-graph/package.nix b/pkgs/by-name/le/lemon-graph/package.nix
index 58e08d50c58d..d89dc9350ad5 100644
--- a/pkgs/by-name/le/lemon-graph/package.nix
+++ b/pkgs/by-name/le/lemon-graph/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   cmake,
   python3,
 }:
@@ -15,8 +16,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1j6kp9axhgna47cfnmk1m7vnqn01hwh7pf1fp76aid60yhjwgdvi";
   };
 
-  buildInputs = [ python3 ];
-  nativeBuildInputs = [ cmake ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of lemon-0.x-to-1.x.sh
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
 
   # error: no viable conversion from ...
   doCheck = !stdenv.hostPlatform.isDarwin;
