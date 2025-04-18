From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tts: 0.25.1 -> 0.26.0
Date: Fri, 18 Apr 2025 16:19:24 +0000
Message-ID: <399785.patch.62aec1000c13@nixpkgs.nixlore.dev>
In-Reply-To: <399785@nixpkgs.nixlore.dev>
References: <399785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399785/commits/62aec1000c133d68c7476b7fef0875cf29c1a5b7
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tts/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tts/package.nix b/pkgs/by-name/tt/tts/package.nix
index 0ca185eec217..694d1901f376 100644
--- a/pkgs/by-name/tt/tts/package.nix
+++ b/pkgs/by-name/tt/tts/package.nix
@@ -10,20 +10,21 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "coqui-tts";
-  version = "0.25.1";
+  version = "0.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "idiap";
     repo = "coqui-ai-TTS";
     tag = "v${version}";
-    hash = "sha256-5w1Y9wdoJ+EV/WBwK3nqyY60NEsMjQsfE4g+sJB7VwQ=";
+    hash = "sha256-tLTurOwSzKvejb31yijmH3LFZGJHYp0OW0ckS7Ds5ig=";
   };
 
   postPatch =
     let
       relaxedConstraints = [
         "bnunicodenormalizer"
+        "coqpit-config"
         "cython"
         "gruut"
         "inflect"
