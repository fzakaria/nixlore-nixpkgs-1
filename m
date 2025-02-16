From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrive: 2.5.3 -> 2.5.4, revert 9b05844
Date: Sun, 16 Feb 2025 21:50:41 +0000
Message-ID: <382671.patch.e10c34c0ac09@nixpkgs.nixlore.dev>
In-Reply-To: <382671@nixpkgs.nixlore.dev>
References: <382671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382671/commits/e10c34c0ac099334d64e140a733cb5ad05a72032
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrive/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 5a7aabb7050c..b68944dd20dc 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -4,7 +4,6 @@
   coreutils,
   curl,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   ldc,
   libnotify,
@@ -19,24 +18,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "onedrive";
-  version = "2.5.3";
+  version = "2.5.4";
 
   src = fetchFromGitHub {
     owner = "abraunegg";
     repo = "onedrive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Lek1tW0alQQvlOHpz//M/y4iJY3PWRkcmXGLwjCLozk=";
+    hash = "sha256-KJ+6Yo5tod36yMihBamdzCGzVOTItN9OgUd05pAyTxc=";
   };
 
-  patches = [
-    # remove when updating to v2.5.4
-    (fetchpatch {
-      name = "fix-openssl-version-check-error.patch";
-      url = "https://github.com/abraunegg/onedrive/commit/d956318b184dc119d65d7a230154df4097171a6d.patch";
-      hash = "sha256-LGmKqYgFpG4MPFrHXqvlDp7Cxe3cEGYeXXH9pCXtGkU=";
-    })
-  ];
-
   outputs = [
     "out"
     "doc"
