From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] genealogos-cli: fix meta
Date: Thu, 20 Mar 2025 20:05:12 +0000
Message-ID: <391651.patch.a91bb21a6047@nixpkgs.nixlore.dev>
In-Reply-To: <391651@nixpkgs.nixlore.dev>
References: <391651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391651/commits/a91bb21a6047656b2c790e5a495435f7882b6f2d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/genealogos/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/genealogos/default.nix b/pkgs/development/tools/genealogos/default.nix
index 8e886dad0da9..bbd360d659ae 100644
--- a/pkgs/development/tools/genealogos/default.nix
+++ b/pkgs/development/tools/genealogos/default.nix
@@ -18,7 +18,7 @@ let
       src = fetchFromGitHub {
         owner = "tweag";
         repo = "genealogos";
-        rev = "v${version}";
+        tag = "v${version}";
         hash = "sha256-EQrKInsrqlpjySX6duylo++2qwglB3EqGfLFJucOQM8=";
         # Genealogos' fixture tests contain valid nix store paths, and are thus incompatible with a fixed-output-derivation.
         # To avoid this, we just remove the tests
@@ -41,13 +41,18 @@ let
       # Since most tests were removed, just skip testing
       doCheck = false;
 
-      meta = with lib; {
-        description = "A Nix sbom generator";
+      meta = {
+        description = "Nix sbom generator";
         homepage = "https://github.com/tweag/genealogos";
-        license = licenses.mit;
-        maintainers = with maintainers; [ erin ];
-        changelog = "https://github.com/tweag/genealogos/blob/${src.rev}/CHANGELOG.md";
-        mainProgram = "genealogos";
+        license = lib.licenses.mit;
+        maintainers = with lib.maintainers; [ erin ];
+        changelog = "https://github.com/tweag/genealogos/blob/${src.tag}/CHANGELOG.md";
+        mainProgram =
+          {
+            api = "genealogos-api";
+            cli = "genealogos";
+          }
+          .${crate};
         platforms = lib.platforms.unix;
       };
     };
