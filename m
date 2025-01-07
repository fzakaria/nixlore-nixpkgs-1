From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oxefmsynth: fix license violation vstsdk, fix antipatterns
Date: Tue, 07 Jan 2025 12:07:03 +0000
Message-ID: <371766.patch.110bf9d6338b@nixpkgs.nixlore.dev>
In-Reply-To: <371766@nixpkgs.nixlore.dev>
References: <371766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371766/commits/110bf9d6338b64618e24cbc5275947f86406ee74
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxefmsynth/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ox/oxefmsynth/package.nix b/pkgs/by-name/ox/oxefmsynth/package.nix
index b569dccb8723..850f6c7c8492 100644
--- a/pkgs/by-name/ox/oxefmsynth/package.nix
+++ b/pkgs/by-name/ox/oxefmsynth/package.nix
@@ -8,23 +8,24 @@
 
 let
 
-  vst-sdk = stdenv.mkDerivation rec {
+  vst-sdk = stdenv.mkDerivation {
     name = "vstsdk3610_11_06_2018_build_37";
     src = fetchzip {
-      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
+      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip";
       sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
     };
     installPhase = "cp -r . $out";
-  };
 
+  };
+  version = "1.3.5";
 in
 stdenv.mkDerivation rec {
   pname = "oxefmsynth";
-  version = "1.3.5";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "oxesoft";
-    repo = pname;
+    repo = "oxefmsynth";
     rev = "v${version}";
     sha256 = "1rk71ls33a38wx8i22plsi7d89cqqxrfxknq5i4f9igsw1ipm4gn";
   };
@@ -40,11 +41,14 @@ stdenv.mkDerivation rec {
     install -Dm644 oxevst64.so -t $out/lib/lxvst
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/oxesoft/oxefmsynth";
     description = "Open source VST 2.4 instrument plugin";
-    maintainers = [ maintainers.hirenashah ];
+    maintainers = [ lib.maintainers.hirenashah ];
     platforms = [ "x86_64-linux" ];
-    license = licenses.gpl3Only;
+    license = [
+      lib.licenses.gpl3Only
+      lib.licenses.unfree
+    ];
   };
 }
