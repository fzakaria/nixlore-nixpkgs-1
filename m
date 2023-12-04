From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wagtail: add patch for CVE-2023-45809
Date: Mon, 04 Dec 2023 22:56:52 +0000
Message-ID: <272146.patch.c77f7a3881cd@nixpkgs.nixlore.dev>
In-Reply-To: <272146@nixpkgs.nixlore.dev>
References: <272146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272146/commits/c77f7a3881cd6bcfab29c75f118aaf8c856abdc5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wagtail/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 54f5a8ce1790..b0be74b76fd0 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -9,6 +9,7 @@
 , django_treebeard
 , djangorestframework
 , draftjs-exporter
+, fetchpatch
 , fetchPypi
 , html5lib
 , l18n
@@ -30,6 +31,14 @@ buildPythonPackage rec {
     sha256 = "sha256-s89gs3H//Dc3k6BLZUC4APyDgiWY9LetWAkI+kXQTf8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-45809.patch";
+      url = "https://github.com/wagtail/wagtail/commit/0bacd29473107d9d7f5b723a15a683449679756d.patch";
+      sha256 = "sha256-f14ZvO3UYZDlUNYup9OeqSdArGBL7QZYNP0KB/sQgWc=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace "beautifulsoup4>=4.8,<4.12" "beautifulsoup4>=4.8"
