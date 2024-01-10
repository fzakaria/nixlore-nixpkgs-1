From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/34] cuda-modules: add check for duplicate/misordered outputs
Date: Wed, 10 Jan 2024 02:36:53 +0000
Message-ID: <279952.patch.112d38bb8c21@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/112d38bb8c21660f1aa7501319dec0789701021f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/generic-builders/manifest.nix      | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index cb49f98d7759..d47b979b7029 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -133,7 +133,18 @@ backendStdenv.mkDerivation (
     # brokenConditions :: AttrSet Bool
     # Sets `meta.broken = true` if any of the conditions are true.
     # Example: Broken on a specific version of CUDA or when a dependency has a specific version.
-    brokenConditions = { };
+    brokenConditions = {
+      # Unclear how this is handled by Nix internals.
+      "Duplicate entries in outputs" = finalAttrs.outputs != lists.unique finalAttrs.outputs;
+      # Typically this results in the static output being empty, as all libraries are moved
+      # back to the lib output.
+      "lib output follows static output" =
+        let
+          libIndex = lists.findFirstIndex (x: x == "lib") null finalAttrs.outputs;
+          staticIndex = lists.findFirstIndex (x: x == "static") null finalAttrs.outputs;
+        in
+        libIndex != null && staticIndex != null && libIndex > staticIndex;
+    };
 
     # badPlatformsConditions :: AttrSet Bool
     # Sets `meta.badPlatforms = meta.platforms` if any of the conditions are true.
