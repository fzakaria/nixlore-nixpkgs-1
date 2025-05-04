From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdbus/sdbus-networkmanager: add missing metadata
Date: Sun, 04 May 2025 09:33:54 +0000
Message-ID: <404074.patch.bc4ea30b9385@nixpkgs.nixlore.dev>
In-Reply-To: <404074@nixpkgs.nixlore.dev>
References: <404074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404074/commits/bc4ea30b9385f662d0691f68553effd80caf72b0
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/403654 was accepted for
KlipperScreen, but I neglected to add metadata to its Python
dependencies.
---
 .../python-modules/sdbus-networkmanager/default.nix      | 9 +++++++++
 pkgs/development/python-modules/sdbus/default.nix        | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/sdbus-networkmanager/default.nix b/pkgs/development/python-modules/sdbus-networkmanager/default.nix
index e00c15665d21..5197d640e56f 100644
--- a/pkgs/development/python-modules/sdbus-networkmanager/default.nix
+++ b/pkgs/development/python-modules/sdbus-networkmanager/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildPythonPackage,
   fetchPypi,
   sdbus,
@@ -17,4 +18,12 @@ buildPythonPackage {
     inherit pname version;
     hash = "sha256-NXKsOoGJxoPsBBassUh2F3Oo8Iga09eLbW9oZO/5xQs=";
   };
+
+  meta = with lib; {
+    description = "python-sdbus binds for NetworkManager";
+    homepage = "https://github.com/python-sdbus/python-sdbus-networkmanager";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ camelpunch ];
+    platforms = platforms.linux;
+  };
 }
diff --git a/pkgs/development/python-modules/sdbus/default.nix b/pkgs/development/python-modules/sdbus/default.nix
index a51f3cd84360..5f97378702ab 100644
--- a/pkgs/development/python-modules/sdbus/default.nix
+++ b/pkgs/development/python-modules/sdbus/default.nix
@@ -1,5 +1,6 @@
 {
   pkgs,
+  lib,
   buildPythonPackage,
   fetchPypi,
   pkg-config,
@@ -19,4 +20,12 @@ buildPythonPackage {
     inherit pname version;
     hash = "sha256-QdYbdswFqepB0Q1woR6fmobtlfQPcTYwxeGDQODkx28=";
   };
+
+  meta = with lib; {
+    description = "Modern Python library for D-Bus";
+    homepage = "https://github.com/python-sdbus/python-sdbus";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ camelpunch ];
+    platforms = platforms.linux;
+  };
 }
