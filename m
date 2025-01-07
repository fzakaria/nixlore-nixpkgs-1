From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] add outputSet
Date: Tue, 07 Jan 2025 00:17:59 +0000
Message-ID: <371613.patch.3c0ff38ce125@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/3c0ff38ce1250b3c91f910e091ebe6757f923976
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo-ext/package.nix |  5 +++++
 pkgs/poc/mk-package.nix      | 11 ++++++++++-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
index d5b09f251b09..99e62afafb17 100644
--- a/pkgs/poc/foo-ext/package.nix
+++ b/pkgs/poc/foo-ext/package.nix
@@ -11,6 +11,11 @@ poc-foo.overrideAttrs (
       echo hello world $someVal
     '';
 
+    outputs = [
+      "out"
+      "dev"
+    ];
+
     someVal = "123";
 
     sayer = pkgsBuildHost.kittysay;
diff --git a/pkgs/poc/mk-package.nix b/pkgs/poc/mk-package.nix
index 92dcbedee63e..7fcf92a0f2b3 100644
--- a/pkgs/poc/mk-package.nix
+++ b/pkgs/poc/mk-package.nix
@@ -58,11 +58,11 @@ let
       };
     };
 
-  # IMPORTANT: we cannot generate .out and friends because those names are taken from finalAttrs.outputs
   makeDrvAttrs =
     finalAttrs: prevAttrs:
     let
       outputs = finalAttrs.drvAttrs.outputs or [ "out" ];
+      # someone should really document derivationStrict!!!
       backingDrv = builtins.derivationStrict finalAttrs.drvAttrs;
     in
     prevAttrs
@@ -71,7 +71,16 @@ let
       inherit (backingDrv) drvPath;
       outPath = backingDrv.${finalAttrs.outputName};
       type = "derivation";
+
+      # note: since the names of outputSet depend on finalAttrs we have to use outputSet, we cannot merge with other attributes, like with mkDerivation
+      outputSet = lib.listToAttrs (
+        lib.map (output: {
+          name = output;
+          value = finalAttrs.overrideAttrs (_: _: { outputName = output; });
+        }) outputs
+      );
     };
+
 in
 
 /*
