From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jsawk: remove
Date: Tue, 06 Aug 2024 23:40:57 +0000
Message-ID: <332855.patch.686fce87800b@nixpkgs.nixlore.dev>
In-Reply-To: <332855@nixpkgs.nixlore.dev>
References: <332855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332855/commits/686fce87800b3ba3ab039ba61136e8752c2b6e91
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead and unmaintained since it was introduced in nixpkgs.
---
 pkgs/tools/text/jsawk/default.nix | 29 -----------------------------
 pkgs/top-level/aliases.nix        |  1 +
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/tools/text/jsawk/default.nix

diff --git a/pkgs/tools/text/jsawk/default.nix b/pkgs/tools/text/jsawk/default.nix
deleted file mode 100644
index 9547e65dc43d..000000000000
--- a/pkgs/tools/text/jsawk/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, spidermonkey_102 }:
-
-stdenv.mkDerivation {
-  pname = "jsawk";
-  version = "1.5-pre";
-  src = fetchFromGitHub {
-    owner = "micha";
-    repo = "jsawk";
-    rev = "5a14c4af3c7b59807701b70a954ecefc6f77e978";
-    sha256 = "0z3vdr3c8nvdrrxkjv9b4xg47mdb2hsknxpimw6shgwbigihapyr";
-  };
-  dontBuild = true;
-  nativeBuildInputs = [ makeWrapper ];
-  installPhase = ''
-    mkdir -p $out/bin
-    cp $src/jsawk $out/bin/
-    wrapProgram $out/bin/jsawk \
-      --prefix PATH : "${spidermonkey_102}/bin"
-  '';
-
-  meta = {
-    description = "Like awk, but for JSON";
-    mainProgram = "jsawk";
-    homepage = "https://github.com/micha/jsawk";
-    license = lib.licenses.publicDomain;
-    maintainers = with lib.maintainers; [ puffnfresh ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e831bd025759..94cccc0943c1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -689,6 +689,7 @@ mapAliases ({
   jfbview = throw "'jfbview' has been removed, because it depends on an outdated and insecure version of mupdf"; # Added 2023-06-27
   jira-cli = throw "jira-cli was removed because it is no longer maintained"; # Added 2023-02-28
   join-desktop = throw "'join-desktop' has been removed because it is unmaintained upstream"; # Added 2023-10-04
+  jsawk = throw "'jsawk' has been removed because it is unmaintained upstream"; # Added 2028-08-07
 
   # Julia
   julia_18 = throw "'julia_18' has been removed from nixpkgs as it has reached end of life"; # Added 2024-01-11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbc717638f52..a0bcc33bd2a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9221,8 +9221,6 @@ with pkgs;
 
   jrnl = callPackage ../applications/misc/jrnl { };
 
-  jsawk = callPackage ../tools/text/jsawk { };
-
   jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
 
   jscoverage = callPackage ../development/tools/misc/jscoverage { };
