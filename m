From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carto: remove orphaned symlinks
Date: Sat, 03 May 2025 21:12:00 +0000
Message-ID: <404008.patch.4183f9bf1f7e@nixpkgs.nixlore.dev>
In-Reply-To: <404008@nixpkgs.nixlore.dev>
References: <404008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404008/commits/4183f9bf1f7edc538b30a4f55e56415a74f3b1e7
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carto/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/carto/package.nix b/pkgs/by-name/ca/carto/package.nix
index 1183c7bdd983..193d5657318e 100644
--- a/pkgs/by-name/ca/carto/package.nix
+++ b/pkgs/by-name/ca/carto/package.nix
@@ -19,6 +19,11 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  postInstall = ''
+    # Remove broken symlinks
+    find "$out/lib/node_modules" -xtype l -delete
+  '';
+
   meta = {
     changelog = "https://github.com/mapbox/carto/blob/${src.rev}/CHANGELOG.md";
     description = "Mapnik stylesheet compiler";
