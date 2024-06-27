From: "Richard Davis" <davisrichard437@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitakers-words: init at 1.97FC
Date: Thu, 27 Jun 2024 01:42:08 +0000
Message-ID: <322793.patch.10ada0615992@nixpkgs.nixlore.dev>
In-Reply-To: <322793@nixpkgs.nixlore.dev>
References: <322793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322793/commits/10ada06159920ad4d1742710dace4c016695f1e1
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://mk270.github.io/whitakers-words/index.html
---
 pkgs/by-name/wh/whitakers-words/package.nix | 75 +++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/wh/whitakers-words/package.nix

diff --git a/pkgs/by-name/wh/whitakers-words/package.nix b/pkgs/by-name/wh/whitakers-words/package.nix
new file mode 100644
index 000000000000..d068f1072221
--- /dev/null
+++ b/pkgs/by-name/wh/whitakers-words/package.nix
@@ -0,0 +1,75 @@
+{ stdenvNoCC
+, lib
+, gnat
+, gprbuild
+, fetchFromGitHub
+, writeShellScriptBin
+, symlinkJoin
+}:
+
+let
+  pkg = stdenvNoCC.mkDerivation {
+    pname = "whitakers-words";
+    version = "1.97FC";
+
+    src = fetchFromGitHub {
+      owner = "mk270";
+      repo = "whitakers-words";
+      rev = "9b11477e53f4adfb17d6f6aa563669dc71e0a680";
+      sha256 = "sha256-f/8dQff2min0FivBKTk/kcwwoW5IfajAjsdkALT52xU=";
+    };
+
+    nativeBuildInputs = [
+      gprbuild
+      gnat
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin $out/lib/whitakers-words
+
+      cp -r bin $out/lib/whitakers-words/bin
+      cp -r lib $out/lib/whitakers-words/lib
+      cp *.GEN $out/lib/whitakers-words/
+      cp *.LAT $out/lib/whitakers-words/
+      cp *.SEC $out/lib/whitakers-words/
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "A Latin-English dictionary";
+      longDescription = ''
+        This program, WORDS, takes keyboard input or a file of Latin text lines
+        and provides an analysis of each word individually.
+
+        The dictionary contains over 39000 entries, as would be counted in an
+        ordinary dictionary. This expands to almost twice that number of
+        individual stems and, through additional word construction with hundreds
+        of prefixes and suffixes, may generate more, leading to many hundreds of
+        thousands of ‘words’ that can be formed by declension and
+        conjugation. This version of WORDS provides a tool to help in
+        translations for the Latin student. It is now a large dictionary by any
+        measure and can be helpful to advanced users. The dictionary will
+        continue to grow - slowly.
+      '';
+      homepage = "http://mk270.github.io/whitakers-words";
+      license = lib.licenses.unfreeRedistributable;
+      maintainers = [ lib.maintainers.davisrichard437 ];
+      mainProgram = "words";
+    };
+  };
+
+  script = writeShellScriptBin "words"
+    ''
+      cd ${pkg}/lib/whitakers-words
+      ./bin/words "$@"
+    '';
+
+in
+
+symlinkJoin {
+  inherit (pkg) name meta;
+  paths = [ pkg script ];
+}
