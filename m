From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.trainer: 0.0.36 -> 0.2.0 and switch to idiap fork
Date: Sat, 28 Dec 2024 11:19:41 +0000
Message-ID: <368793.patch.293bc58a61ef@nixpkgs.nixlore.dev>
In-Reply-To: <368793@nixpkgs.nixlore.dev>
References: <368793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368793/commits/293bc58a61efd96a9d1a8494e18f422f81c93682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 to unbreak build: original coqui-ai repo is not maintained anymore.
 https://www.idiap.ch/en/

(cherry picked from commit 4cab5e034c88c14b658292e0c42425f54222c559)
---
 .../python-modules/trainer/default.nix        | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
index 117e954e7f30..1f5662feba3f 100644
--- a/pkgs/development/python-modules/trainer/default.nix
+++ b/pkgs/development/python-modules/trainer/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   fetchpatch,
 
+  hatchling,
+
   coqpit,
   fsspec,
   torch,
@@ -17,32 +19,24 @@
 }:
 
 let
-  pname = "trainer";
-  version = "0.0.36";
+  pname = "coqui-tts-trainer";
+  version = "0.2.0";
 in
 buildPythonPackage {
   inherit pname version;
   format = "pyproject";
 
   src = fetchFromGitHub {
-    owner = "coqui-ai";
-    repo = "Trainer";
+    owner = "idiap";
+    repo = "coqui-ai-Trainer";
     rev = "refs/tags/v${version}";
-    hash = "sha256-z6TOzWqE3NytkdG3nUzh9GpFVGQEXFyzSQ8gvdB4wiw=";
+    hash = "sha256-zm8BTfXvfwuWpmHFcSxuu+/V4bKanSBU2dniQboVdLY=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "add-support-for-python312.patch";
-      hash = "sha256-V5RPn/2pGKzQrf/SIRU3imo6nBhpBEJpI7HsFYbVZj4=";
-      url = "https://github.com/coqui-ai/Trainer/commit/0278012c7e6f5972b656d11757add4ab89f6d272.patch";
-    })
+  nativeBuildInputs = [
+    hatchling
   ];
 
-  postPatch = ''
-    sed -i 's/^protobuf.*/protobuf/' requirements.txt
-  '';
-
   propagatedBuildInputs = [
     coqpit
     fsspec
@@ -65,8 +59,8 @@ buildPythonPackage {
 
   meta = with lib; {
     description = "General purpose model trainer, as flexible as it gets";
-    homepage = "https://github.com/coqui-ai/Trainer";
-    changelog = "https://github.com/coqui-ai/Trainer/releases/tag/v${version}";
+    homepage = "https://github.com/idiap/coqui-ai-Trainer";
+    changelog = "https://github.com/idiap/coqui-ai-Trainer/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = teams.tts.members;
   };
