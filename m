From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qradiolink: 0.8.11-1 -> 0.9.0-1
Date: Thu, 05 Sep 2024 11:30:28 +0000
Message-ID: <339774.patch.554baf851537@nixpkgs.nixlore.dev>
In-Reply-To: <339774@nixpkgs.nixlore.dev>
References: <339774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339774/commits/554baf851537f72212a64282a3c6bef715cddec7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qradiolink/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
index ab413ca82e38..035f97fd1915 100644
--- a/pkgs/applications/radio/qradiolink/default.nix
+++ b/pkgs/applications/radio/qradiolink/default.nix
@@ -19,17 +19,18 @@
 , speex
 , speexdsp
 , cppzmq
+, uhd
 }:
 
 gnuradio3_8.pkgs.mkDerivation rec {
   pname = "qradiolink";
-  version = "0.8.11-1";
+  version = "0.9.0-1";
 
   src = fetchFromGitHub {
     owner = "qradiolink";
     repo = "qradiolink";
     rev = version;
-    sha256 = "sha256-62+eKaLt9DlTebbnLPVJFx68bfWb7BrdQHocyJTfK28=";
+    sha256 = "sha256-Js6DzmUG8O9c9VvjE6hc7JGuFmgc1Wq41zVJb8Us/yI=";
   };
 
   preBuild = ''
@@ -67,6 +68,7 @@ gnuradio3_8.pkgs.mkDerivation rec {
     libsndfile
     cppzmq
     gnuradio3_8.qwt
+    uhd
   ] ++ lib.optionals (gnuradio3_8.hasFeature "gr-ctrlport") [
     thrift
     gnuradio3_8.unwrapped.python.pkgs.thrift
