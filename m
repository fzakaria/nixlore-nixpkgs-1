From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildPythonPackage: fix overriders of derivation outputs
Date: Fri, 01 Dec 2023 09:32:56 +0000
Message-ID: <271391.patch.90014860f77c@nixpkgs.nixlore.dev>
In-Reply-To: <271391@nixpkgs.nixlore.dev>
References: <271391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271391/commits/90014860f77c03d189a3ed11517cc7cc18b962cc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix             | 17 +++++++++++++----
 .../python/python2/mk-python-derivation.nix     | 17 +++++++++++++----
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c14c6bc096fd..576f11907af0 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -300,7 +300,16 @@ let
   passthru.updateScript = let
       filename = builtins.head (lib.splitString ":" self.meta.position);
     in attrs.passthru.updateScript or [ update-python-libraries filename ];
-in lib.extendDerivation
-  (disabled -> throw "${name} not supported for interpreter ${python.executable}")
-  passthru
-  self
+in lib.extendDerivation' {
+    condition = disabled -> throw "${name} not supported for interpreter ${python.executable}";
+    inherit passthru;
+    overriderNames = [
+      "override"
+      "overrideAttrs"
+      "overrideDerivation"
+      "overridePythonAttrs"
+    ];
+    # false if `overridePythonAttrs` is passed through `<pkg>.passthru`
+    # true otherwise
+    keepOverriders = !(attrs?passthru && attrs.passthru?overridePythonAttrs);
+  } self
diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 1a6f9c784cf6..cff3200346af 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -244,7 +244,16 @@ let
   passthru.updateScript = let
       filename = builtins.head (lib.splitString ":" self.meta.position);
     in attrs.passthru.updateScript or [ update-python-libraries filename ];
-in lib.extendDerivation
-  (disabled -> throw "${name} not supported for interpreter ${python.executable}")
-  passthru
-  self
+in lib.extendDerivation' {
+    condition = disabled -> throw "${name} not supported for interpreter ${python.executable}";
+    inherit passthru;
+    overriderNames = [
+      "override"
+      "overrideAttrs"
+      "overrideDerivation"
+      "overridePythonAttrs"
+    ];
+    # false if `overridePythonAttrs` is passed through `<pkg>.passthru`
+    # true otherwise
+    keepOverriders = !(attrs?passthru && attrs.passthru?overridePythonAttrs);
+  } self
