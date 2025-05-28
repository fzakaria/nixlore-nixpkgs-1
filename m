From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpaca: 5.2.0 -> 6.0.5
Date: Wed, 28 May 2025 23:45:33 +0000
Message-ID: <411922.patch.123eb00eada8@nixpkgs.nixlore.dev>
In-Reply-To: <411922@nixpkgs.nixlore.dev>
References: <411922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411922/commits/123eb00eada8f496b5bc19d71f16500ccb5897f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 8403c0b37c79..78b1263c3610 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -20,14 +20,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "5.2.0";
+  version = "6.0.5";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
     tag = version;
-    hash = "sha256-uUGsdHrqzA5fZ4LNtX04H4ue9n4JQrkTYW2PCCFYFHc=";
+    hash = "sha256-faxqSUYqf3vRZYeuXAzv+n1inMVwl5KmnndABF77Sus=";
   };
 
   nativeBuildInputs = [
@@ -51,7 +51,6 @@ python3Packages.buildPythonApplication rec {
     pygobject3
     requests
     pillow
-    pypdf
     html2text
     youtube-transcript-api
     pydbus
@@ -59,8 +58,13 @@ python3Packages.buildPythonApplication rec {
     pyicu
     matplotlib
     openai
+    markitdown
   ];
 
+  optional-dependencies = {
+    speech-to-text = [ python3Packages.openai-whisper ];
+  };
+
   dontWrapGApps = true;
 
   makeWrapperArgs = [
