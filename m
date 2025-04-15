From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aravis: 0.8.33 -> 0.8.34
Date: Tue, 15 Apr 2025 20:03:49 +0000
Message-ID: <398967.patch.9439477fa457@nixpkgs.nixlore.dev>
In-Reply-To: <398967@nixpkgs.nixlore.dev>
References: <398967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398967/commits/9439477fa4576b31740b4ac56345ce01dfbd7c8f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aravis/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index 7f2f7ce4a2f3..5447efb9e304 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -30,13 +30,13 @@ assert enableViewer -> wrapGAppsHook3 != null;
 
 stdenv.mkDerivation rec {
   pname = "aravis";
-  version = "0.8.33";
+  version = "0.8.34";
 
   src = fetchFromGitHub {
     owner = "AravisProject";
     repo = "aravis";
-    rev = version;
-    sha256 = "sha256-D6zcTCaFJxJ2VhhsgEFu5+3Xx1MJov4ryrtA0VkjZlY=";
+    tag = version;
+    hash = "sha256-6tCV2QyzlMNnkXlRz41JT05FeBcRckHXM50VGY5/BnM=";
   };
 
   outputs = [
@@ -82,6 +82,9 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  # needed for fakegv tests
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Library for video acquisition using GenICam cameras";
     longDescription = ''
