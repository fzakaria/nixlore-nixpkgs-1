From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libsemanage: fix python native library filename
Date: Mon, 07 Apr 2025 04:39:38 +0000
Message-ID: <396725.patch.9de17e0a2e2c@nixpkgs.nixlore.dev>
In-Reply-To: <396725@nixpkgs.nixlore.dev>
References: <396725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396725/commits/9de17e0a2e2c3fff0d7296ee3cb23957487b6f96
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need Python in this build to install one of the build outputs with
the correct filename.
---
 pkgs/os-specific/linux/libsemanage/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
index eae78b62785d..465d06aa1033 100644
--- a/pkgs/os-specific/linux/libsemanage/default.nix
+++ b/pkgs/os-specific/linux/libsemanage/default.nix
@@ -32,11 +32,17 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    bison
-    flex
-    pkg-config
-  ] ++ lib.optional enablePython swig;
+  nativeBuildInputs =
+    [
+      bison
+      flex
+      pkg-config
+    ]
+    ++ lib.optionals enablePython [
+      python
+      swig
+    ];
+
   buildInputs = [
     libsepol
     libselinux
