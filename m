From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] poetryPlugins.poetry-plugin-up: mark broken
Date: Sun, 05 Jan 2025 14:11:57 +0000
Message-ID: <371138.patch.40397fbf15f5@nixpkgs.nixlore.dev>
In-Reply-To: <371138@nixpkgs.nixlore.dev>
References: <371138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371138/commits/40397fbf15f502b36aa1e57d193fda0b55a30e07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix
index 90feed499dc2..dfc2de383b6a 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix
@@ -20,14 +20,17 @@ buildPythonPackage rec {
     hash = "sha256-PWHbMDGL9CGLRmvFWLOztUW0f/TJioPjQtAgpyCbAqw=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
+  buildInputs = [
+    poetry
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
-    poetry
   ];
 
   preCheck = ''
@@ -40,5 +43,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/MousaZeidBaker/poetry-plugin-up/releases/tag/${version}";
     license = licenses.mit;
     maintainers = [ maintainers.k900 ];
+    # https://github.com/MousaZeidBaker/poetry-plugin-up/pull/70
+    broken = lib.versionAtLeast poetry.version "2";
   };
 }
