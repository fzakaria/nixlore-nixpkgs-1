From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-manager: document passthru.tests.upstreamPackaging
Date: Mon, 19 May 2025 08:54:10 +0000
Message-ID: <408653.patch.989ea05ca537@nixpkgs.nixlore.dev>
In-Reply-To: <408653@nixpkgs.nixlore.dev>
References: <408653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408653/commits/989ea05ca537aa8b6036c279f23fdb47faa70b18
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index 132f021ef871..bcde9a65e914 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -85,15 +85,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     };
     tests = {
       /**
-        Ensure that upstream's packaging code has not changed.
-        Otherwise we might have to modify ours accordingly.
         This is a fixed-output derivation triggered by version bumps.
+        The `outputHash` below would need to be updated manually from time
+        to time. It records the hash of upstream's packaging file, i.e.
+
+          $src/home-manager/default.nix
+
+        The test will fail (by design) once this packaging file is changed
+        upstream. The failure serves as an indicator that we should probably
+        update the `package.nix` here in Nixpkgs as well.
+
+        Once the changes from $src/home-manager/default.nix is incorporated
+        here, we can update the `outputHash` below to silence the test
+        failure.
       */
       upstreamPackaging =
-        runCommand "home-manager-${finalAttrs.version}.nix"
+        runCommand "home-manager-upstream-package-${finalAttrs.version}.nix"
           {
-            outputHashMode = "recursive";
             outputHash = "sha256-O290IaZj50YwuCPtzyeAK9pMSseZpBwgXHG/lpVfzFY=";
+            outputHashMode = "recursive";
           }
           ''
             echo "# upstream packaging code (for reference only)" > $out
