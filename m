From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] h2: add passthru.updateScript
Date: Wed, 15 Nov 2023 17:20:59 +0000
Message-ID: <267706.patch.209b5b57076d@nixpkgs.nixlore.dev>
In-Reply-To: <267706@nixpkgs.nixlore.dev>
References: <267706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267706/commits/209b5b57076dfcdb47a2e6abf85e3bf5264d7847
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/h2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index 1edde85898ee..ab8249d7f28c 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -1,4 +1,4 @@
-{ lib, maven, fetchFromGitHub, jre, makeWrapper }:
+{ lib, maven, fetchFromGitHub, jre, makeWrapper, nix-update-script }:
 
 maven.buildMavenPackage rec {
   pname = "h2";
@@ -29,6 +29,9 @@ maven.buildMavenPackage rec {
     cp -r h2/src/docsrc/* $doc/share/doc/h2
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex" "^version-([0-9.]+)$" ];
+  };
 
   meta = with lib; {
     description = "The Java SQL database";
