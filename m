From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] netlify-cli: Use mkPackage
Date: Sun, 17 Mar 2024 21:58:30 +0000
Message-ID: <296769.patch.f5c9bdd880c6@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/f5c9bdd880c630c8ec472c5d223762f1ed463fc8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the all-packages.nix entry to be removed
thanks to pkgs/by-name 🎉
---
 pkgs/by-name/ne/netlify-cli/package.nix | 91 ++++++++++++++-----------
 pkgs/top-level/all-packages.nix         |  4 --
 2 files changed, 53 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index f766204b4477..4989e3818bd1 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -1,43 +1,58 @@
-{
-  buildNpmPackage,
-  callPackage,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  nodejs,
-  pkg-config,
-  vips,
-}:
+{ mkPackage }:
+mkPackage (
+  {
+    lib,
+    layers,
+    stdenv,
+    fetchFromGitHub,
+    nix-update-script,
+    pkg-config,
+    vips,
+    callPackage,
+    testers,
+    nodejs_20,
+    ...
+  }:
+  [
+    (layers.derivation { inherit stdenv; })
+    (this: old: {
+      name = "netlify-cli";
+      version = "18.0.0";
 
-buildNpmPackage rec {
-  pname = "netlify-cli";
-  version = "18.0.0";
+      deps = old.deps // {
+        nodejs = nodejs_20;
+      };
 
-  src = fetchFromGitHub {
-    owner = "netlify";
-    repo = "cli";
-    tag = "v${version}";
-    hash = "sha256-LGnFVg7c+CMgjxkVdy/rdoo6uU5HaOwGKRDHRe5Hz3Y=";
-  };
+      npmFetch.hash = "sha256-ONLkCbmmY45/sRwaGUWhA187YVtCcdPVnD7ZMFoQ2Y0=";
 
-  npmDepsHash = "sha256-ONLkCbmmY45/sRwaGUWhA187YVtCcdPVnD7ZMFoQ2Y0=";
+      setup = {
+        buildInputs = [ vips ];
+        nativeBuildInputs = [ pkg-config ];
+        src = fetchFromGitHub {
+          owner = "netlify";
+          repo = "cli";
+          tag = "v${this.version}";
+          hash = "sha256-fK+Z6bqnaqSYXgO0lUbGALZeCiAnvMd6LkMSH7JB7J8=";
+        };
+      };
 
-  inherit nodejs;
+      public = old.public // {
+        tests = {
+          version = testers.testVersion { package = this.public; };
+          run = callPackage ./test.nix { netlify-cli = this.public; };
+        };
+        updateScript = nix-update-script { };
+      };
 
-  buildInputs = [ vips ];
-  nativeBuildInputs = [ pkg-config ];
-
-  passthru = {
-    tests.test = callPackage ./test.nix { };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Netlify command line tool";
-    homepage = "https://github.com/netlify/cli";
-    changelog = "https://github.com/netlify/cli/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ roberth ];
-    mainProgram = "netlify";
-  };
-}
+      meta = {
+        description = "Netlify command line tool";
+        homepage = "https://github.com/netlify/cli";
+        changelog = "https://github.com/netlify/cli/blob/v${this.version}/CHANGELOG.md";
+        license = lib.licenses.mit;
+        maintainers = with lib.maintainers; [ roberth ];
+        mainProgram = "netlify";
+      };
+    })
+    layers.buildNpmPackage
+  ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b3168230b0a..0e9b878fbeb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4333,10 +4333,6 @@ with pkgs;
     };
   });
 
-  netlify-cli = callPackage ../by-name/ne/netlify-cli/package.nix {
-    nodejs = nodejs_20;
-  };
-
   netpbm = callPackage ../tools/graphics/netpbm { };
 
   networkmanager = callPackage ../tools/networking/networkmanager { };
