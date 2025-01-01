From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manga-ocr: relax 'numpy<2' constraint
Date: Wed, 01 Jan 2025 12:12:59 +0000
Message-ID: <369936.patch.3bdf9dd812b5@nixpkgs.nixlore.dev>
In-Reply-To: <369936@nixpkgs.nixlore.dev>
References: <369936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369936/commits/3bdf9dd812b5d8d2e2b14a98dd4b5d964eeeda2b
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build failure in #369935

I'll also create an upstream PR for the same.

As best I can tell, relaxing this constraint gives us a perfectly
working package. I've verified the application launches, and basic OCR
functionality works.
---
 pkgs/development/python-modules/manga-ocr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
index 892e3b43a20c..3c8ea272b7a5 100644
--- a/pkgs/development/python-modules/manga-ocr/default.nix
+++ b/pkgs/development/python-modules/manga-ocr/default.nix
@@ -37,6 +37,11 @@ buildPythonPackage rec {
     unidic-lite
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "numpy<2" "numpy"
+  '';
+
   meta = with lib; {
     description = "Optical character recognition for Japanese text, with the main focus being Japanese manga";
     homepage = "https://github.com/kha-white/manga-ocr";
