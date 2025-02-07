From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrive: 2.5.3 -> 2.5.4
Date: Fri, 07 Feb 2025 17:02:41 +0000
Message-ID: <380141.patch.b2f002ced044@nixpkgs.nixlore.dev>
In-Reply-To: <380141@nixpkgs.nixlore.dev>
References: <380141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380141/commits/b2f002ced0445fa338d09154aa0390957ef1e189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrive/package.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 5a7aabb7050c..0081a5ab59b6 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -1,16 +1,15 @@
 {
   lib,
+  stdenv,
   autoreconfHook,
   coreutils,
   curl,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   ldc,
   libnotify,
   pkg-config,
   sqlite,
-  stdenv,
   systemd,
   testers,
   # Boolean flags
@@ -19,24 +18,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "onedrive";
-  version = "2.5.3";
+  version = "2.5.4";
 
   src = fetchFromGitHub {
     owner = "abraunegg";
     repo = "onedrive";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Lek1tW0alQQvlOHpz//M/y4iJY3PWRkcmXGLwjCLozk=";
+    tag = "v${finalAttrs.version}";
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
