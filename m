From: =?utf-8?q?J=C3=A1nos_Kukovecz?= <kukoveczjanos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headsetcontrol: 3.0.0 -> 3.1.0
Date: Mon, 07 Jul 2025 17:15:27 +0000
Message-ID: <423265.patch.821dbd384e09@nixpkgs.nixlore.dev>
In-Reply-To: <423265@nixpkgs.nixlore.dev>
References: <423265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423265/commits/821dbd384e0927b25445c240b2d10153703caf3a
X-GitHub-Login: kukovecz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Sapd/HeadsetControl/releases/tag/3.1.0
---
 pkgs/by-name/he/headsetcontrol/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/he/headsetcontrol/package.nix b/pkgs/by-name/he/headsetcontrol/package.nix
index 05f3ffec1834..954edcd0d48c 100644
--- a/pkgs/by-name/he/headsetcontrol/package.nix
+++ b/pkgs/by-name/he/headsetcontrol/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   hidapi,
   udevCheckHook,
@@ -10,22 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "headsetcontrol";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "Sapd";
     repo = "HeadsetControl";
     rev = version;
-    sha256 = "sha256-N1c94iAJgCPhGNDCGjMINg0AL2wPX5gVIsJ+pzn/l9Y=";
+    sha256 = "sha256-9LUqYV0MMTtlFYZCEn81kML5F46GDYWYwoKpO0UORcQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/Sapd/HeadsetControl/pull/337.patch";
-      hash = "sha256-18w9BQsMljEA/eY3rnosHvKwhiaF79TrWH/ayuyZMrM=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     udevCheckHook
