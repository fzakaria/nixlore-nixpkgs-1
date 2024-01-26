From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/76] python3Packages.fonttools: add patch for CVE-2023-45139
Date: Fri, 26 Jan 2024 16:19:19 +0000
Message-ID: <284049.patch.19879dd31b40@nixpkgs.nixlore.dev>
In-Reply-To: <284049@nixpkgs.nixlore.dev>
References: <284049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284049/commits/19879dd31b40ebbf131d4ab41d51f2e8a9f1ea47
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fonttools/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
index 3c167debba37..07f60371d96b 100644
--- a/pkgs/development/python-modules/fonttools/default.nix
+++ b/pkgs/development/python-modules/fonttools/default.nix
@@ -4,6 +4,7 @@
 , pythonOlder
 , isPyPy
 , fetchFromGitHub
+, fetchpatch
 , setuptools-scm
 , fs
 , lxml
@@ -36,6 +37,14 @@ buildPythonPackage rec {
     hash = "sha256-fcFFJi9Hr0m74LwFIhhhm/bMfxepAvg4/ymU53MmsPg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-45139.patch";
+      url = "https://github.com/fonttools/fonttools/commit/9f61271dc1ca82ed91f529b130fe5dc5c9bf1f4c.patch";
+      hash = "sha256-29OB21B8S4hGZlvNJnOTYTFAmEii+z5oK6tycoK3PXc=";
+    })
+  ];
+
   nativeBuildInputs = [ setuptools-scm ];
 
   passthru.optional-dependencies = let
