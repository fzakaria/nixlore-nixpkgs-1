From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] musikcube: 3.0.2 -> 3.0.3
Date: Mon, 08 Jul 2024 09:21:37 +0000
Message-ID: <325482.patch.1bb61c9080ad@nixpkgs.nixlore.dev>
In-Reply-To: <325482@nixpkgs.nixlore.dev>
References: <325482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325482/commits/1bb61c9080adaeb40c9ae4b6bb7222a11f8bbcf1
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index db91a2952bf2..1496f3065198 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -2,7 +2,7 @@
 , cmake
 , curl
 , fetchFromGitHub
-, ffmpeg
+, ffmpeg_7-headless
 , gnutls
 , lame
 , lib
@@ -29,15 +29,18 @@
 , coreaudioSupport ? stdenv.hostPlatform.isDarwin, CoreAudio
 }:
 
+let
+  ffmpeg = ffmpeg_7-headless;
+in
 stdenv.mkDerivation rec {
   pname = "musikcube";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "clangen";
     repo = pname;
     rev = version;
-    hash = "sha512-IakZy6XsAE39awjzQI+R11JCPeQSaibx6+uX8Iea5WdlCundeovnPwSAi6RzzZl9dr2UftzzEiF4Aun8VMtqVA==";
+    hash = "sha512-Yqh35hyGzGZlh4UoHK0MGYBa+zugYJg3F+8F223saTdDChiX4cSncroSTexRyJVGm7EE8INNJoXg3HU6bZ08lA==";
   };
 
   outputs = [ "out" "dev" ];
