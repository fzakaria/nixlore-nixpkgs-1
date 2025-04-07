From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mutagen: fix for hypothesis CI profile
Date: Mon, 07 Apr 2025 14:10:26 +0000
Message-ID: <396831.patch.d6bfe18fbf2f@nixpkgs.nixlore.dev>
In-Reply-To: <396831@nixpkgs.nixlore.dev>
References: <396831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396831/commits/d6bfe18fbf2f97a17e3a61c599fa54fb2ff33e28
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mutagen/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
index c66f33c6d988..9c9f5c32bb86 100644
--- a/pkgs/development/python-modules/mutagen/default.nix
+++ b/pkgs/development/python-modules/mutagen/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchPypi,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -29,6 +30,15 @@ buildPythonPackage rec {
     hash = "sha256-cZ+t7wqXjDG0zzyVYmGzxYtpSLMgIweKIRex3gnw/Jk=";
   };
 
+  patches = [
+    # fix compatibility with hypothesis CI profile
+    # (remove on next release)
+    (fetchpatch {
+      url = "https://github.com/quodlibet/mutagen/commit/967212631719de1aeccbd6855c5b6d03f271fdfe.patch";
+      hash = "sha256-jfCz8qTGZpnP6ICMB9K/Dgyp9TQeMuDq+V6kPFA3Q44=";
+    })
+  ];
+
   outputs = [
     "out"
     "doc"
