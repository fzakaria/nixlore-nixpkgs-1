From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onedrive: nixpkgs-hammering fix order of outputs = and sec=
Date: Fri, 06 Jun 2025 16:07:19 +0000
Message-ID: <414545.patch.059e8d771d5d@nixpkgs.nixlore.dev>
In-Reply-To: <414545@nixpkgs.nixlore.dev>
References: <414545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414545/commits/059e8d771d5dd198dd763e84753f4cc89c441b3e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrive/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 86519396d605..7d64e2a16af7 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "onedrive";
   version = "2.5.6";
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "abraunegg";
     repo = "onedrive";
@@ -28,12 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AFaz1RkrtsdTZfaWobdcADbzsAhbdCzJPkQX6Pa7hN8=";
   };
 
-  outputs = [
-    "out"
-    "doc"
-    "man"
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     installShellFiles
