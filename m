From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] flake.nix: make pure
Date: Thu, 06 Jun 2024 15:04:29 +0000
Message-ID: <317772.patch.8233812d546a@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772/commits/8233812d546ab7eb23e830d7c516f067893cad88
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/flake.nix b/flake.nix
index d920d5d0ddda..90d249647896 100644
--- a/flake.nix
+++ b/flake.nix
@@ -5,14 +5,15 @@
 
   outputs = { self }:
     let
-      jobs = import ./pkgs/top-level/release.nix {
-        nixpkgs = self;
-      };
-
       libVersionInfoOverlay = import ./lib/flake-version-info.nix self;
       lib = (import ./lib).extend libVersionInfoOverlay;
 
       forAllSystems = lib.genAttrs lib.systems.flakeExposed;
+
+      jobs = forAllSystems (system: import ./pkgs/top-level/release.nix {
+        nixpkgs = self;
+        inherit system;
+      });
     in
     {
       lib = lib.extend (final: prev: {
@@ -44,11 +45,12 @@
       });
 
       checks.x86_64-linux = {
-        tarball = jobs.tarball;
+        tarball = jobs.x86_64-linux.tarball;
         # Test that ensures that the nixosSystem function can accept a lib argument
         # Note: prefer not to extend or modify `lib`, especially if you want to share reusable modules
         #       alternatives include: `import` a file, or put a custom library in an option or in `_module.args.<libname>`
         nixosSystemAcceptsLib = (self.lib.nixosSystem {
+          pkgs = self.legacyPackages.x86_64-linux;
           lib = self.lib.extend (final: prev: {
             ifThisFunctionIsMissingTheTestFails = final.id;
           });
@@ -67,7 +69,7 @@
       };
 
       htmlDocs = {
-        nixpkgsManual = jobs.manual;
+        nixpkgsManual = jobs.x86_64-linux.manual;
         nixosManual = (import ./nixos/release-small.nix {
           nixpkgs = self;
         }).nixos.manual.x86_64-linux;
