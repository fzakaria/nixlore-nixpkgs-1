From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdf-parser: 0.7.4 -> 0.7.9
Date: Sun, 15 Sep 2024 08:16:22 +0000
Message-ID: <342003.patch.f23cdfedfa6c@nixpkgs.nixlore.dev>
In-Reply-To: <342003@nixpkgs.nixlore.dev>
References: <342003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342003/commits/f23cdfedfa6ce783fa97edfa88f63bb49e4a8cb3
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DidierStevens/DidierStevensSuite/compare/5f81a8f7a8aac15b580413f6f3a2ec3d72c5d10c..91faa8f5d101e9216de0206af44d9864818ba233#diff-901accb21b87dbbf58011e6c337f4f45cd040ed7b65e61cbc266089767e3fb38
---
 pkgs/tools/misc/pdf-parser/default.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/pdf-parser/default.nix b/pkgs/tools/misc/pdf-parser/default.nix
index 614bb9d30826..b083ebd3e4ed 100644
--- a/pkgs/tools/misc/pdf-parser/default.nix
+++ b/pkgs/tools/misc/pdf-parser/default.nix
@@ -7,16 +7,26 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pdf-parser";
-  version = "0.7.4";
+  version = "0.7.9";
+  pyproject = false;
 
   src = fetchzip {
     url = "https://didierstevens.com/files/software/pdf-parser_V${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-sIprS2vp7z+rmtZn69yea0EmC3WftNfRVoxQLzj3acg=";
+    hash = "sha256-1mFThtTe1LKkM/MML44RgskGv3FZborNVBsTqSKanks=";
   };
 
-  format = "other";
+  postPatch = ''
+    # quote regular expressions correctly
+    substituteInPlace pdf-parser.py \
+      --replace-fail \
+        "re.sub('" \
+        "re.sub(r'" \
+      --replace-fail \
+        "re.match('" \
+        "re.match(r'"
+  '';
 
   installPhase = ''
     install -Dm555 pdf-parser.py $out/bin/pdf-parser.py
@@ -24,7 +34,7 @@ python3Packages.buildPythonApplication rec {
 
   preFixup = ''
     substituteInPlace $out/bin/pdf-parser.py \
-      --replace '/usr/bin/python' '${python3Packages.python}/bin/python'
+      --replace-fail '/usr/bin/python' '${python3Packages.python}/bin/python'
   '';
 
   passthru.updateScript = writeScript "update-pdf-parser" ''
