From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] python3Packages.docutils: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:34 +0000
Message-ID: <383766.patch.7c93ee15979b@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/7c93ee15979be90bf1dae31c22f40174e0741212
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docutils/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index 260befeb00f4..2789c78eca25 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   fetchFromRepoOrCz,
   buildPythonPackage,
@@ -34,13 +33,9 @@ let
 
     nativeCheckInputs = [ pillow ];
 
-    # Only Darwin needs LANG, but we could set it in general.
-    # It's done here conditionally to prevent mass-rebuilds.
-    checkPhase =
-      lib.optionalString stdenv.hostPlatform.isDarwin ''LANG="en_US.UTF-8" LC_ALL="en_US.UTF-8" ''
-      + ''
-        ${python.interpreter} test/alltests.py
-      '';
+    checkPhase = ''
+      ${python.interpreter} test/alltests.py
+    '';
 
     # Create symlinks lacking a ".py" suffix, many programs depend on these names
     postFixup = ''
