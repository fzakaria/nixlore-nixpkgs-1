From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.islpy: fix darwin build by setting 10.13 min version
Date: Tue, 19 Nov 2024 21:33:24 +0000
Message-ID: <357399.patch.0ede1ee7bb69@nixpkgs.nixlore.dev>
In-Reply-To: <357399@nixpkgs.nixlore.dev>
References: <357399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357399/commits/0ede1ee7bb69e4a53038bee4da979a123d84b88e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/islpy/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index 5cded1ba84a5..6c550a650b9e 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -13,6 +14,8 @@
 
   # buildInputs
   isl,
+  apple-sdk_11,
+  darwinMinVersionHook,
 
   # tests
   pytestCheckHook,
@@ -44,7 +47,12 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  buildInputs = [ isl ];
+  buildInputs =
+    [ isl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "10.13")
+    ];
 
   dontUseCmakeConfigure = true;
 
