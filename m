From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gleam: remove with lib
Date: Fri, 18 Apr 2025 02:32:19 +0000
Message-ID: <399635.patch.cea55be347ea@nixpkgs.nixlore.dev>
In-Reply-To: <399635@nixpkgs.nixlore.dev>
References: <399635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399635/commits/cea55be347ea5c226d9d4071a2fa5a96a40b19d1
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
index 9ceef8854914..61653aef31eb 100644
--- a/pkgs/development/compilers/gleam/default.nix
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -44,12 +44,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Statically typed language for the Erlang VM";
     mainProgram = "gleam";
     homepage = "https://gleam.run/";
-    license = licenses.asl20;
-    maintainers = teams.beam.members ++ [ lib.maintainers.philtaken ];
     changelog = "https://github.com/gleam-lang/gleam/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = lib.teams.beam.members ++ [ lib.maintainers.philtaken ];
   };
 })
