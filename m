From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] Avoid top-level `with ...;` in pkgs/tools/package-management/pdm/default.nix
Date: Tue, 26 Mar 2024 19:01:11 +0000
Message-ID: <299278.patch.733bec2e72f0@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/733bec2e72f0bbb5074b83d846353d8fa9f05a63
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/pdm/default.nix | 35 +++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
index 88ed0768b1d8..8c69dbb953da 100644
--- a/pkgs/tools/package-management/pdm/default.nix
+++ b/pkgs/tools/package-management/pdm/default.nix
@@ -30,9 +30,40 @@ let
     };
     self = python;
   };
-in
 
-with python.pkgs;
+  inherit (python.pkgs)
+    blinker
+    buildPythonApplication
+    cachecontrol
+    certifi
+    dep-logic
+    findpython
+    first
+    importlib-metadata
+    installer
+    packaging
+    pdm-backend
+    platformdirs
+    pyproject-hooks
+    pytestCheckHook
+    pytest-httpserver
+    pytest-mock
+    pytest-rerunfailures
+    pytest-xdist
+    pythonAtLeast
+    python-dotenv
+    pythonOlder
+    requests-toolbelt
+    resolvelib
+    rich
+    shellingham
+    tomli
+    tomlkit
+    truststore
+    unearth
+    virtualenv
+    ;
+in
 buildPythonApplication rec {
   pname = "pdm";
   version = "2.12.4";
