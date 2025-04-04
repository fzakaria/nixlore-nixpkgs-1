From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qvge: 0.6.3 -> 0.6.3-unstable-2024-04-08
Date: Fri, 04 Apr 2025 10:56:47 +0000
Message-ID: <396000.patch.651ceef8830b@nixpkgs.nixlore.dev>
In-Reply-To: <396000@nixpkgs.nixlore.dev>
References: <396000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396000/commits/651ceef8830bae895330da43f08db78bfa17fae7
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qvge/default.nix             | 9 +++++----
 pkgs/applications/graphics/qvge/set-graphviz-path.patch | 4 ++--
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/graphics/qvge/default.nix b/pkgs/applications/graphics/qvge/default.nix
index 18cae4c331ad..38f74d11f327 100644
--- a/pkgs/applications/graphics/qvge/default.nix
+++ b/pkgs/applications/graphics/qvge/default.nix
@@ -12,13 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "qvge";
-  version = "0.6.3";
+  version = "0.6.3-unstable-2024-04-08";
 
   src = fetchFromGitHub {
     owner = "ArsMasiuk";
-    repo = pname;
-    tag = "v${version}";
-    sha256 = "sha256-rtbUAp3l0VZsu+D9HCHM3q0UkDLflw50rYRq/LP4Wu4=";
+    repo = "qvge";
+    #tag = "v${version}";
+    rev = "5751948358d407673cfda10f52892683be143d42";
+    hash = "sha256-Rh8ahS/9x2aWu4THjLKoog58+yJoCQ6GETaAQTW4Hq8=";
   };
 
   sourceRoot = "${src.name}/src";
diff --git a/pkgs/applications/graphics/qvge/set-graphviz-path.patch b/pkgs/applications/graphics/qvge/set-graphviz-path.patch
index d18eb81c5d04..3d003c0657c3 100644
--- a/pkgs/applications/graphics/qvge/set-graphviz-path.patch
+++ b/pkgs/applications/graphics/qvge/set-graphviz-path.patch
@@ -1,7 +1,7 @@
 diff --git i/commonui/CNodeEditorUIController.cpp w/commonui/CNodeEditorUIController.cpp
 index 7dacd48..64983e4 100644
---- i/commonui/CNodeEditorUIController.cpp
-+++ w/commonui/CNodeEditorUIController.cpp
+--- i/qvgeui/CNodeEditorUIController.cpp
++++ w/qvgeui/CNodeEditorUIController.cpp
 @@ -123,7 +123,7 @@ CNodeEditorUIController::CNodeEditorUIController(CMainWindow *parent) :
  	QString pathToGraphviz = QCoreApplication::applicationDirPath() + "/../tools/graphviz";
  	m_optionsData.graphvizPath = QFileInfo(pathToGraphviz).absoluteFilePath();
