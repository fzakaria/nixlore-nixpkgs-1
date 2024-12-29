From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] devtoolbox: 1.2 -> 1.2.1
Date: Sun, 29 Dec 2024 19:12:49 +0000
Message-ID: <369214.patch.dc1dae4730e9@nixpkgs.nixlore.dev>
In-Reply-To: <369214@nixpkgs.nixlore.dev>
References: <369214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369214/commits/dc1dae4730e95fdf3d4a9fb1166bb39f1d651624
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9372fffd29ceae5305bfb03bb58911460ca04cd1)
---
 pkgs/by-name/de/devtoolbox/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devtoolbox/package.nix b/pkgs/by-name/de/devtoolbox/package.nix
index c058aa36e3ec..68ac11eb34e4 100644
--- a/pkgs/by-name/de/devtoolbox/package.nix
+++ b/pkgs/by-name/de/devtoolbox/package.nix
@@ -14,19 +14,27 @@
   webkitgtk_6_0,
   gcr_4,
   gdk-pixbuf,
+  autoPatchelfHook,
+  appstream,
+  libxml2,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "devtoolbox";
-  version = "1.2";
+  version = "1.2.1";
   pyproject = false; # uses meson
 
   src = fetchFromGitHub {
     owner = "aleiepure";
     repo = "devtoolbox";
-    rev = "v${version}";
-    hash = "sha256-tSH7H2Y/+8EpuM4+Fa0iL/pSJSVtFDXlO2w/xwpzps0=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yeOX2ASQWpo3TN9ou25voOVD3pSK4SE0CDXHkrwu+E4=";
   };
 
+  postPatch = ''
+    substituteInPlace src/views/reverse_cron.py \
+      --replace-fail '"\D"' 'r"\D"'
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -35,6 +43,9 @@ python3Packages.buildPythonApplication rec {
     blueprint-compiler
     wrapGAppsHook4
     desktop-file-utils
+    autoPatchelfHook
+    appstream
+    libxml2
   ];
 
   buildInputs = [
@@ -76,6 +87,8 @@ python3Packages.buildPythonApplication rec {
   # Contains an unusable devtoolbox-run-script
   postInstall = ''
     rm -r $out/devtoolbox
+    ln -s $out/share/locale/zh_Hant $out/share/locale/zh_TW
+    ln -s $out/share/locale/zh_Hans $out/share/locale/zh_CN
   '';
 
   preFixup = ''
