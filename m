From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] schemaspy: add passthru.updateScript
Date: Sat, 24 Aug 2024 14:25:00 +0000
Message-ID: <337020.patch.9d8b60c697b7@nixpkgs.nixlore.dev>
In-Reply-To: <337020@nixpkgs.nixlore.dev>
References: <337020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337020/commits/9d8b60c697b7245d477984ab06f1a8943b65232a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/schemaspy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/database/schemaspy/default.nix b/pkgs/development/tools/database/schemaspy/default.nix
index 5e07beaff6f7..e8937c67b186 100644
--- a/pkgs/development/tools/database/schemaspy/default.nix
+++ b/pkgs/development/tools/database/schemaspy/default.nix
@@ -6,6 +6,7 @@
 , fetchFromGitHub
 , graphviz
 , ensureNewerSourcesHook
+, nix-update-script
 }:
 
 maven.buildMavenPackage rec {
@@ -56,6 +57,8 @@ maven.buildMavenPackage rec {
       --prefix PATH : "$wrappedPath"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://schemaspy.org";
     description = "Document your database simply and easily";
