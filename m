From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mbrola-voices: keep the same pname-version even by default
Date: Wed, 24 Jul 2024 13:11:04 +0000
Message-ID: <329650.patch.7210897b18fd@nixpkgs.nixlore.dev>
In-Reply-To: <329650@nixpkgs.nixlore.dev>
References: <329650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329650/commits/7210897b18fd9728d5e1980e3e1cd59aab551282
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we got just "source" as the name, which was ugly.
---
 pkgs/applications/audio/mbrola/voices.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/mbrola/voices.nix b/pkgs/applications/audio/mbrola/voices.nix
index 4244a9b62ae9..e31bb57d034e 100644
--- a/pkgs/applications/audio/mbrola/voices.nix
+++ b/pkgs/applications/audio/mbrola/voices.nix
@@ -8,11 +8,15 @@
 }:
 
 let
+  pname = "mbrola-voices";
+  version = "0-unstable-2020-03-30";
+
   src = fetchFromGitHub {
     owner = "numediart";
     repo = "MBROLA-voices";
     rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";
     hash = "sha256-QBUggnde5iNeCESzxE0btVVTDOxc3Kdk483mdGUXHvA=";
+    name = "${pname}-${version}";
   };
 
   meta = {
@@ -26,10 +30,7 @@ if (languages == [ ]) then
   src // { inherit meta; }
 else
   stdenv.mkDerivation {
-    pname = "mbrola-voices";
-    version = "0-unstable-2020-03-30";
-
-    inherit src;
+    inherit pname version src;
 
     postPatch = ''
       shopt -s extglob
