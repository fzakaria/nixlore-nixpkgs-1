From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python312Packages.mail-parser: switch to pypa builder
Date: Tue, 22 Oct 2024 00:12:57 +0000
Message-ID: <350376.patch.1c1cbf949641@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/1c1cbf9496418fe965cc4b9f881f4d016ab01a02
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mail-parser/default.nix       | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
index fbac89a71b2e..85b975b0c9c2 100644
--- a/pkgs/development/python-modules/mail-parser/default.nix
+++ b/pkgs/development/python-modules/mail-parser/default.nix
@@ -4,27 +4,31 @@
   python,
   glibcLocales,
   fetchFromGitHub,
+  setuptools,
   six,
-  simplejson,
 }:
 
 buildPythonPackage rec {
   pname = "mail-parser";
   version = "4.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SpamScope";
-    repo = pname;
+    repo = "mail-parser";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-WpV1WJFwzAquPXimew86YpEp++dnkIiBe5E4lMBDl7w=";
+    hash = "sha256-WpV1WJFwzAquPXimew86YpEp++dnkIiBe5E4lMBDl7w=";
   };
 
   LC_ALL = "en_US.utf-8";
 
   nativeBuildInputs = [ glibcLocales ];
-  propagatedBuildInputs = [
-    simplejson
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "ipaddress" ];
+
+  dependencies = [
     six
   ];
 
