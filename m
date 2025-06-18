From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gqlgenc: use patch from upstream
Date: Wed, 18 Jun 2025 09:14:21 +0000
Message-ID: <417786.patch.e6e69118f71d@nixpkgs.nixlore.dev>
In-Reply-To: <417786@nixpkgs.nixlore.dev>
References: <417786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417786/commits/e6e69118f71dadec088bac26daf9062a16aa05a0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gq/gqlgenc/fix-version.patch | 11 -----------
 pkgs/by-name/gq/gqlgenc/package.nix       |  7 ++++++-
 2 files changed, 6 insertions(+), 12 deletions(-)
 delete mode 100644 pkgs/by-name/gq/gqlgenc/fix-version.patch

diff --git a/pkgs/by-name/gq/gqlgenc/fix-version.patch b/pkgs/by-name/gq/gqlgenc/fix-version.patch
deleted file mode 100644
index 083660c9b2f7..000000000000
--- a/pkgs/by-name/gq/gqlgenc/fix-version.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/main.go
-+++ b/main.go
-@@ -9,7 +9,7 @@
- 	"github.com/urfave/cli/v2"
- )
- 
--const version = "0.31.0"
-+var version string
- 
- var versionCmd = &cli.Command{
- 	Name:  "version",
diff --git a/pkgs/by-name/gq/gqlgenc/package.nix b/pkgs/by-name/gq/gqlgenc/package.nix
index fdf28ea3d6db..e7fbbffdf53c 100644
--- a/pkgs/by-name/gq/gqlgenc/package.nix
+++ b/pkgs/by-name/gq/gqlgenc/package.nix
@@ -1,6 +1,7 @@
 {
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   versionCheckHook,
 }:
@@ -17,7 +18,11 @@ buildGoModule (finalAttrs: {
   };
 
   patches = [
-    ./fix-version.patch
+    (fetchpatch2 {
+      name = "fix-version.patch";
+      url = "https://github.com/Yamashou/gqlgenc/commit/aad0599a70780696a9530a7adffebfff53538695.patch?full_index=1";
+      hash = "sha256-moidhkkO/5It8kH1VlwbV+YLlMOTXKH3RyLKGCA2chw=";
+    })
   ];
 
   excludedPackages = [ "example" ];
