From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qutebrowser: add missing colorama dependency
Date: Fri, 12 Jul 2024 04:59:47 +0000
Message-ID: <326464.patch.f9f03f7297f8@nixpkgs.nixlore.dev>
In-Reply-To: <326464@nixpkgs.nixlore.dev>
References: <326464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326464/commits/f9f03f7297f86ae78841fda4b83e6cd0b419745f
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use newer `dependencies` array for python deps.
---
 .../networking/browsers/qutebrowser/default.nix          | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 9d506d7f654d..2091a31ff5bf 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -45,13 +45,15 @@ python3.pkgs.buildPythonApplication {
     glib-networking
   ];
 
+  propagatedBuildInputs = lib.optional stdenv.isLinux qtwayland;
+
   nativeBuildInputs = [
     wrapQtAppsHook asciidoc
     docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
-    python3.pkgs.pygments
   ];
 
-  propagatedBuildInputs = with python3.pkgs; ([
+  dependencies = with python3.pkgs; ([
+    colorama
     pyyaml (if isQt6 then pyqt6-webengine else pyqtwebengine) jinja2 pygments
     # scripts and userscripts libs
     tldextract beautifulsoup4
@@ -62,8 +64,7 @@ python3.pkgs.buildPythonApplication {
     adblock
     # for the qute-bitwarden user script to be able to copy the TOTP token to clipboard
     pyperclip
-  ] ++ lib.optional stdenv.isLinux qtwayland
-  );
+  ]);
 
   patches = [
     ./fix-restart.patch
