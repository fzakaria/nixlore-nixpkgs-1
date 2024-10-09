From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mediamtx: 1.9.1 -> 1.9.2
Date: Wed, 09 Oct 2024 15:46:21 +0000
Message-ID: <347519.patch.646197d7db0e@nixpkgs.nixlore.dev>
In-Reply-To: <347519@nixpkgs.nixlore.dev>
References: <347519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347519/commits/646197d7db0e95a21a0172cd897748adefd61a46
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediamtx/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/mediamtx/package.nix b/pkgs/by-name/me/mediamtx/package.nix
index 58c3bab2b160..b0cc36acefcd 100644
--- a/pkgs/by-name/me/mediamtx/package.nix
+++ b/pkgs/by-name/me/mediamtx/package.nix
@@ -15,26 +15,27 @@ in
 buildGoModule rec {
   pname = "mediamtx";
   # check for hls.js version updates in internal/servers/hls/hlsjsdownloader/VERSION
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "bluenviron";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-DCt0P0DHlWFAQ5i4+7U5+Q2XcCPlSZrlj+Ljcyg/Wj0=";
+    hash = "sha256-aHVSGyrLuLX/RYf1I1dDackmOeU3m24QcwBus4Uly0I=";
   };
 
-  vendorHash = "sha256-YKNNQPEdO8K7Lpm/S86GKD3QcNcyvwZSrBspZJMJ78Y=";
+  vendorHash = "sha256-YpwbFCfI2kfmX3nI1G9OGUv5qpZ/JMis5VyUkqsESZA=";
 
   postPatch = ''
     cp ${hlsJs} internal/servers/hls/hls.min.js
+    echo "v${version}" > internal/core/VERSION
   '';
 
+  subPackages = [ "." ];
+
   # Tests need docker
   doCheck = false;
 
-  ldflags = [ "-X github.com/bluenviron/mediamtx/internal/core.version=v${version}" ];
-
   passthru.tests = {
     inherit (nixosTests) mediamtx;
   };
