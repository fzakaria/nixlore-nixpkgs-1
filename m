From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etesync-dav: 0.32.1-unstable-2024-09-02 -> 0.33.4
Date: Tue, 03 Dec 2024 00:18:33 +0000
Message-ID: <361272.patch.e8ee2d42c6da@nixpkgs.nixlore.dev>
In-Reply-To: <361272@nixpkgs.nixlore.dev>
References: <361272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361272/commits/e8ee2d42c6da74575cc969be9e1be579a799bc32
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etesync-dav/package.nix | 40 ++++++++++++-------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/et/etesync-dav/package.nix b/pkgs/by-name/et/etesync-dav/package.nix
index 56496205babc..f0c0e1c6a3fc 100644
--- a/pkgs/by-name/et/etesync-dav/package.nix
+++ b/pkgs/by-name/et/etesync-dav/package.nix
@@ -2,36 +2,34 @@
   lib,
   stdenv,
   nixosTests,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   radicale,
 }:
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "etesync-dav";
-  version = "0.32.1-unstable-2024-09-02";
+  version = "0.33.4";
 
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "etesync-dav";
-    rev = "b9b23bf6fba60d42012008ba06023bccd9109c08";
-    hash = "sha256-wWhwnOlwE1rFgROTSj90hlSw4k48fIEdk5CJOXoecuQ=";
+    tag = "v${version}";
+    hash = "sha256-g+rK762tSWPDaBsaTwpTzfK/lqVs+Z/Qrpq2HCpipQE=";
   };
 
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      appdirs
-      etebase
-      etesync
-      flask
-      flask-wtf
-      msgpack
-      setuptools
-      (python.pkgs.toPythonModule (radicale.override { python3 = python; }))
-      requests
-      types-setuptools
-    ]
-    ++ requests.optional-dependencies.socks;
+  dependencies = with python3Packages; [
+    appdirs
+    etebase
+    etesync
+    flask
+    flask-wtf
+    msgpack
+    setuptools
+    (python3Packages.toPythonModule (radicale.override { python3 = python; }))
+    requests
+    types-setuptools
+    requests.optional-dependencies.socks
+  ];
 
   doCheck = false;
 
@@ -43,7 +41,7 @@ python3.pkgs.buildPythonApplication {
     homepage = "https://www.etesync.com";
     description = "Secure, end-to-end encrypted, and privacy respecting sync for contacts, calendars and tasks";
     mainProgram = "etesync-dav";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       thyol
       valodim
