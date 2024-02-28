From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] nixops_unstable_*: Remove ad-hoc selectedPlugins overriding state
Date: Wed, 28 Feb 2024 14:27:28 +0000
Message-ID: <292099.patch.576be941f8cc@nixpkgs.nixlore.dev>
In-Reply-To: <292099@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099/commits/576be941f8cceed14a6a937a61e42814a553312d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nixops/default.nix       | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index f8373efdfecf..8bcd0f9db630 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -37,13 +37,19 @@ let
 
     availablePlugins = this.plugins this.python.pkgs;
 
+    selectedPlugins = [];
+
     # selector is a function mapping pythonPackages to a list of plugins
     # e.g. nixops_unstable.withPlugins (ps: with ps; [ nixops-aws ])
     withPlugins = selector:
-      let
+      this.extend (this: _old: {
         selectedPlugins = selector this.availablePlugins;
+      });
+
+    rawPackage =
+      let
         r = this.python.pkgs.toPythonApplication (this.python.pkgs.nixops.overridePythonAttrs (old: {
-          propagatedBuildInputs = old.propagatedBuildInputs ++ selectedPlugins;
+          propagatedBuildInputs = old.propagatedBuildInputs ++ this.selectedPlugins;
 
           # Propagating dependencies leaks them through $PYTHONPATH which causes issues
           # when used in nix-shell.
@@ -52,15 +58,14 @@ let
           '';
 
           passthru = old.passthru // {
-            inherit selectedPlugins;
-            inherit (this) availablePlugins withPlugins python;
+            inherit (this) selectedPlugins availablePlugins withPlugins python;
             tests = old.passthru.tests // {
               nixos = old.passthru.tests.nixos.passthru.override {
                 nixopsPkg = r;
               };
             }
               # Make sure we also test with a configuration that's been extended with a plugin.
-              // lib.optionalAttrs (selectedPlugins == [ ]) {
+              // lib.optionalAttrs (this.selectedPlugins == [ ]) {
               withAPlugin =
                 lib.recurseIntoAttrs
                   (this.withPlugins (ps: with ps; [ nixops-encrypted-links ])).tests;
@@ -70,7 +75,7 @@ let
       in
       r;
 
-    public = this.withPlugins (ps: []);
+    public = this.rawPackage;
   };
 
   minimal = encapsulate nixopsContextBase;
