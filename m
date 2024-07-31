From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtimelog: unstable-2023-10-05 -> 0.12.0
Date: Wed, 31 Jul 2024 07:28:59 +0000
Message-ID: <331219.patch.dd7198480710@nixpkgs.nixlore.dev>
In-Reply-To: <331219@nixpkgs.nixlore.dev>
References: <331219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331219/commits/dd7198480710369d130634662b8f93d59c2abef8
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/gtimelog/gtimelog/releases/tag/0.12.0
- https://github.com/gtimelog/gtimelog/blob/0.12.0/CHANGES.rst#0120-2024-04-03
---
 pkgs/by-name/gt/gtimelog/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
index d37e2a60eb3f..f2abb96e3fea 100644
--- a/pkgs/by-name/gt/gtimelog/package.nix
+++ b/pkgs/by-name/gt/gtimelog/package.nix
@@ -4,16 +4,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gtimelog";
-  version = "unstable-2023-10-05";
-  format = "setuptools";
+  version = "0.12.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = "ba606cbe8eef0e3dc098c6ab3bcbe381bf7ef410";
-    hash = "sha256-+iBHfbUJtAtI/vcHj0Y8f9OxAp1SnhQyMqedVzSYPZQ=";
+    owner = "gtimelog";
+    repo = "gtimelog";
+    rev = "refs/tags/${version}";
+    hash = "sha256-NlKAgAnZWodXF4eybcNOSxexjhegRgQEWoAPd+KWzsw=";
   };
 
+  build-system = with python3Packages; [
+    setuptools-scm
+  ];
+
   nativeBuildInputs = [ wrapGAppsHook3 gobject-introspection ];
   buildInputs = [ glibcLocales gtk3 libsoup_3 libsecret ];
   propagatedBuildInputs = with python3Packages; [
