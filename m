From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shellhub-agent: 0.32.0 -> 0.33.0
Date: Sat, 12 Dec 2026 14:28:20 +0000
Message-ID: <601374.patch.6fadd06d2870@nixpkgs.nixlore.dev>
In-Reply-To: <601374@nixpkgs.nixlore.dev>
References: <601374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601374/commits/6fadd06d28709846d02a3bbc038df0a5e35a134a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shellhub-io/shellhub/releases/tag/v0.33.0
Diff: https://github.com/shellhub-io/shellhub/compare/v0.32.0...v0.33.0

Point the new background child disconnect test to coreutils. Its
script runs sleep and mv, which the build sandbox does not have in
the session PATH.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 3637303fba1026cb6a870932873f3b057bd94b82)
---
 pkgs/by-name/sh/shellhub-agent/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shellhub-agent/package.nix b/pkgs/by-name/sh/shellhub-agent/package.nix
index 3cf2487ffcb7..00ba00e23b93 100644
--- a/pkgs/by-name/sh/shellhub-agent/package.nix
+++ b/pkgs/by-name/sh/shellhub-agent/package.nix
@@ -13,18 +13,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "shellhub-agent";
-  version = "0.32.0";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "shellhub-io";
     repo = "shellhub";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gGWQ1hsDtdhhYhMnNwSABcdNpmaqL2oLQ3TsdOYZeHE=";
+    hash = "sha256-VVhtzOu3DYXJzCUeOVViJTRCUFy/YrfkzyKP4dIjnHQ=";
   };
 
   modRoot = "./agent";
 
-  vendorHash = "sha256-yHN+o5W5ka5Wi1u33uht1r4y140QH7Bn/z2+Uc4G90Q=";
+  vendorHash = "sha256-duQLOEaBSQRMlC373MDhriBPsGyoxY8mlkG8qXe2oh0=";
 
   ldflags = [
     "-s"
@@ -37,7 +37,9 @@ buildGoModule (finalAttrs: {
       --replace-fail '"/bin/true"' '"${coreutils}/bin/true"' \
       --replace-fail 'touch %s' '${coreutils}/bin/touch %s' \
       --replace-fail '$(seq ' '$(${coreutils}/bin/seq ' \
-      --replace-fail 'do sleep ' 'do ${coreutils}/bin/sleep '
+      --replace-fail 'do sleep ' 'do ${coreutils}/bin/sleep ' \
+      --replace-fail '"sleep 60 & ' '"${coreutils}/bin/sleep 60 & ' \
+      --replace-fail '&& mv %[1]s' '&& ${coreutils}/bin/mv %[1]s'
   '';
 
   passthru = {
