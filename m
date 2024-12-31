From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] exhibit: fix launch issues
Date: Tue, 31 Dec 2024 14:19:25 +0000
Message-ID: <369684.patch.c594b096971a@nixpkgs.nixlore.dev>
In-Reply-To: <369684@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684/commits/c594b096971abfde945b831903e3c0bd7d887946
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ex/exhibit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ex/exhibit/package.nix b/pkgs/by-name/ex/exhibit/package.nix
index 59ab5cceb289..8d0e682968a4 100644
--- a/pkgs/by-name/ex/exhibit/package.nix
+++ b/pkgs/by-name/ex/exhibit/package.nix
@@ -24,6 +24,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-/dug7U8ei+gSdepILLqhnoIBhZ5QZePkREtCUl4p1Hs=";
   };
 
+  postPatch = ''
+    substituteInPlace src/logger_lib.py src/window.py \
+      --replace-warn 'os.environ["XDG_DATA_HOME"]' 'os.environ.get("XDG_DATA_HOME", os.path.expanduser("~/.local/share"))'
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -39,6 +44,7 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [
     pygobject3
     f3d_egl
+    wand
   ];
 
   dontWrapGApps = true;
