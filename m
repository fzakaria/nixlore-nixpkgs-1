From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.faster-whisper: unstable-2024-07-26 -> 1.1.0
Date: Thu, 19 Dec 2024 07:16:11 +0000
Message-ID: <366443.patch.d6891a3d6cbb@nixpkgs.nixlore.dev>
In-Reply-To: <366443@nixpkgs.nixlore.dev>
References: <366443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366443/commits/d6891a3d6cbb59daefa5fe6000828cf801eaecf6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SYSTRAN/faster-whisper/compare/d57c5b40b06e59ec44240d93485a95799548af50...v1.1.0

Changelog: https://github.com/SYSTRAN/faster-whisper/releases/tag/v1.1.0
---
 .../python-modules/faster-whisper/default.nix            | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/faster-whisper/default.nix b/pkgs/development/python-modules/faster-whisper/default.nix
index 42ae02fea649..6a8fcbc3df24 100644
--- a/pkgs/development/python-modules/faster-whisper/default.nix
+++ b/pkgs/development/python-modules/faster-whisper/default.nix
@@ -19,15 +19,14 @@
 
 buildPythonPackage rec {
   pname = "faster-whisper";
-  version = "unstable-2024-07-26";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SYSTRAN";
     repo = "faster-whisper";
-    # rev = "refs/tags/v${version}";
-    rev = "d57c5b40b06e59ec44240d93485a95799548af50";
-    hash = "sha256-C/O+wt3dykQJmH+VsVkpQwEAdyW8goMUMKR0Z3Y7jdo=";
+    tag = "v${version}";
+    hash = "sha256-oJBCEwTfon80XQ9XIgnRw0SLvpwX0L5jnezwG0jv3Eg=";
   };
 
   build-system = [
@@ -59,7 +58,7 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    changelog = "https://github.com/SYSTRAN/faster-whisper/releases/tag/v${version}";
+    changelog = "https://github.com/SYSTRAN/faster-whisper/releases/tag/${src.tag}";
     description = "Faster Whisper transcription with CTranslate2";
     homepage = "https://github.com/SYSTRAN/faster-whisper";
     license = licenses.mit;
