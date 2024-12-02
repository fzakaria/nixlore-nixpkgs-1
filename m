From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] invidious: fix playback for proxied video streaming
Date: Mon, 02 Dec 2024 12:54:06 +0000
Message-ID: <361075.patch.368521271ade@nixpkgs.nixlore.dev>
In-Reply-To: <361075@nixpkgs.nixlore.dev>
References: <361075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361075/commits/368521271adeb56306ac9a29aeb6601ef6039cc9
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0cc514472fac619bf4634e99963a474ab628847a)
---
 pkgs/by-name/in/invidious/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 6157e59d01da..17ef1504e805 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -3,6 +3,7 @@
   callPackage,
   crystal,
   fetchFromGitHub,
+  fetchpatch,
   librsvg,
   pkg-config,
   libxml2,
@@ -86,6 +87,15 @@ crystal.buildCrystalPackage rec {
     sqlite
   ];
 
+  patches = [
+    # Fix proxied video streaming: https://github.com/iv-org/invidious/pull/4992
+    (fetchpatch {
+      name = "invidious-fix-video-proxy.patch";
+      url = "https://github.com/iv-org/invidious/compare/aa33d9b7ec5a41867c256542653ad8465fe22e7f~1...3ac8978e96069e58a02e91fc29bf52b8fc651d5c.patch";
+      hash = "sha256-xENsVRfEE9ACLiniOgGMDfdC0ZtJge1e1Lak2orLJro=";
+    })
+  ];
+
   format = "crystal";
   shardsFile = ./shards.nix;
   crystalBinaries.invidious = {
