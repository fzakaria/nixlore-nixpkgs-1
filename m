From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] azure-cli: remove nested with in meta
Date: Sat, 13 Jul 2024 14:51:01 +0000
Message-ID: <326840.patch.440922e97e21@nixpkgs.nixlore.dev>
In-Reply-To: <326840@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840/commits/440922e97e210e9f8e9f9e50ee34761ae790a742
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 208f3e26e0a7..7f038c63c8c5 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -377,7 +377,7 @@ py.pkgs.toPythonApplication (
       };
     };
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/Azure/azure-cli";
       description = "Next generation multi-platform command line experience for Azure";
       downloadPage = "https://github.com/Azure/azure-cli/releases/tag/azure-cli-${version}";
@@ -400,11 +400,11 @@ py.pkgs.toPythonApplication (
         when building `azure-cli`.
       '';
       changelog = "https://github.com/MicrosoftDocs/azure-docs-cli/blob/main/docs-ref-conceptual/release-notes-azure-cli.md";
-      sourceProvenance = [ sourceTypes.fromSource ];
-      license = licenses.mit;
+      sourceProvenance = [ lib.sourceTypes.fromSource ];
+      license = lib.licenses.mit;
       mainProgram = "az";
-      maintainers = with maintainers; [ katexochen ] ++ lib.teams.stridtech.members;
-      platforms = platforms.all;
+      maintainers = with lib.maintainers; [ katexochen ] ++ lib.teams.stridtech.members;
+      platforms = lib.platforms.all;
     };
   }
 )
