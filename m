From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ungoogled-chromium: add mirror
Date: Thu, 15 Aug 2024 11:29:58 +0000
Message-ID: <334834.patch.3aa64fd877a9@nixpkgs.nixlore.dev>
In-Reply-To: <334834@nixpkgs.nixlore.dev>
References: <334834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334834/commits/3aa64fd877a92a3309e603927263dd2c39d9b790
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

README states this code is mirrored to Codeberg:
https://codeberg.org/ungoogled-software/ungoogled-chromium/#mirrors

Nixpkgs should reflect this for when the Microsoft GitHub mirror is
down—which can done simply done with `fetchzip` + `urls`.
---
 .../networking/browsers/chromium/ungoogled.nix       | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
index cf3d0a7d73ad..ce173a48b9a1 100644
--- a/pkgs/applications/networking/browsers/chromium/ungoogled.nix
+++ b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchFromGitHub
+, fetchzip
 , python3Packages
 , makeWrapper
 , patch
@@ -14,10 +14,12 @@ stdenv.mkDerivation {
 
   version = rev;
 
-  src = fetchFromGitHub {
-    owner = "ungoogled-software";
-    repo = "ungoogled-chromium";
-    inherit rev hash;
+  src = fetchzip {
+    urls = [
+      "https://github.com/ungoogled-software/ungoogled-chromium/archive/${rev}.tar.gz"
+      "https://codeberg.org/ungoogled-software/ungoogled-chromium/archive/${rev}.tar.gz"
+    ];
+    inherit hash;
   };
 
   dontBuild = true;
