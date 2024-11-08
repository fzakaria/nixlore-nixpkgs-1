From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] livepeer: 0.5.20 -> 0.8.0
Date: Fri, 08 Nov 2024 04:29:32 +0000
Message-ID: <354396.patch.98b7a76dc23f@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396/commits/98b7a76dc23ffdf9fea9684bf9d2f23dcb10188b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index 945eae96d7ec..c383ef140c8f 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -3,32 +3,40 @@
   fetchFromGitHub,
   buildGoModule,
   pkg-config,
-  ffmpeg,
+  ffmpeg-livepeer,
   gnutls,
   nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "livepeer";
-  version = "0.5.20";
+  version = "0.8.0";
 
   proxyVendor = true;
-  vendorHash = "sha256-aRZoAEnRai8i5H08ReW8lEFlbmarYxU0lBRhR/Llw+M=";
+  vendorHash = "sha256-FCTdPVa10/DUYYuZDLtZsrCXCRoDRfuvnkzhmHJNvrk=";
 
   src = fetchFromGitHub {
     owner = "livepeer";
     repo = "go-livepeer";
     rev = "refs/tags/v${version}";
-    hash = "sha256-cOxIL093Mi+g9Al/SQJ6vdaeBAXUN6ZGsSaVvEIiJpU=";
+    hash = "sha256-UVL5y8z62pHi0mLueIp+iBxtzGf57LpGh+Czwg2pV0Q=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
 
   buildInputs = [
-    ffmpeg
+    ffmpeg-livepeer
     gnutls
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  postPatch = ''
+    rm -rf test/e2e # Require docker
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
