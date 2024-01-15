From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.extendDerivation: Add derivation attribute
Date: Mon, 15 Jan 2024 15:57:16 +0000
Message-ID: <281161.patch.7e91840895ac@nixpkgs.nixlore.dev>
In-Reply-To: <281161@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161/commits/7e91840895acd35e43cfcc37fc604979b6263c67
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the Nix team and in agreeance with Infinisil's
advice to make this change in a non-breaking manner - with a new
attribute that eventually makes drvPath obsolete.
---
 lib/customisation.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0b5cad71fddf..969e62185c0a 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -250,6 +250,8 @@ rec {
           value = commonAttrs // {
             inherit (drv.${outputName}) type outputName;
             outputSpecified = true;
+            # unsafeDiscardOutputDependency: see below
+            derivation = assert condition; drv.${outputName}.derivation or (builtins.unsafeDiscardOutputDependency drv.${outputName}.drvPath);
             drvPath = assert condition; drv.${outputName}.drvPath;
             outPath = assert condition; drv.${outputName}.outPath;
           } //
@@ -264,6 +266,24 @@ rec {
 
       outputsList = map outputToAttrListElement outputs;
     in commonAttrs // {
+      # unsafeDiscardOutputDependency:
+      # Not unsafe.
+      # Nix has two kinds of string contexts for derivation paths:
+      # - Regular store path dependency. It makes the `.drv` and the closure
+      #   of `.drvs` as well as all referenced input sources available.
+      # - DrvDeep, which causes all outputs of all derivations in the closure
+      #   to be added as dependencies. This behavior is rarely what you want,
+      #   unless, say, you're building a 25GB+ image containing everything to
+      #   rebuild each package in the closure of build dependencies for an
+      #   otherwise empty NixOS system. It'd be so big because it includes all
+      #   dependencies, all the way up to the bootstrap binaries.
+      # drvPath was traditionally a DrvDeep dependency, which makes it unsuitable
+      # for many use cases, including usage from a well-behaved Nix CLI.
+      # - `nix build foo.drvPath` _should_ mean: realise all those 25+ GB!
+      # - `nix build foo.derivation` does not realise anything, because it only
+      #   needs to instantiate a normal `.drv` closure, and that already constitutes
+      #   a valid store path.
+      derivation = assert condition; drv.derivation or (builtins.unsafeDiscardOutputDependency drv.drvPath);
       drvPath = assert condition; drv.drvPath;
       outPath = assert condition; drv.outPath;
     };
