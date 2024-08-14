From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.speechrecognition: devendor dependencies
Date: Wed, 14 Aug 2024 20:28:39 +0000
Message-ID: <334707.patch.9eea49356ed2@nixpkgs.nixlore.dev>
In-Reply-To: <334707@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707/commits/9eea49356ed20f9efbe27b21540a0c95ffa640da
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/speechrecognition/default.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index 8629af8a075f..9bceb8083e10 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -10,6 +10,7 @@
   setuptools,
   soundfile,
   typing-extensions,
+  flac,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,15 @@ buildPythonPackage rec {
     hash = "sha256-icXZUg2lVLo8Z5t9ptDj67BjQLnEgrG8geYZ/lZeJt4=";
   };
 
+  postPatch = ''
+    # Remove Bundled binaries
+    rm speech_recognition/flac-*
+    rm -r third-party
+
+    substituteInPlace speech_recognition/audio.py \
+      --replace-fail 'shutil_which("flac")' '"${lib.getExe flac}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
