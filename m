From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pygobject-stubs: Make libraries configurable
Date: Mon, 26 Feb 2024 00:57:29 +0000
Message-ID: <291458.patch.67e48bea655e@nixpkgs.nixlore.dev>
In-Reply-To: <291458@nixpkgs.nixlore.dev>
References: <291458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291458/commits/67e48bea655e2233d217318a81721592bcccd062
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the latest versions are selected.
Let’s allow using older versions for apps that have not upgraded yet.
---
 .../python-modules/pygobject-stubs/default.nix   | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index 9dde5d012225..94cf8e4573e2 100644
--- a/pkgs/development/python-modules/pygobject-stubs/default.nix
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -4,8 +4,19 @@
 , pygobject3
 , pythonOlder
 , setuptools
+, useGtk3 ? false
+, useLibsoup2 ? false
 }:
 
+let
+  config = lib.optionals useGtk3 [
+    "Gtk3"
+    "Gdk3"
+    "GtkSource4"
+  ] ++ lib.optionals useLibsoup2 [
+    "Soup2"
+  ];
+in
 buildPythonPackage rec {
   pname = "pygobject-stubs";
   version = "2.10.0";
@@ -27,6 +38,11 @@ buildPythonPackage rec {
   # This package does not include any tests.
   doCheck = false;
 
+  env = lib.optionalAttrs (config != []) {
+    # Choose which version of libraries to use since only one version can be exported under the name.
+    PYGOBJECT_STUB_CONFIG = lib.concatStringsSep "," config;
+  };
+
   meta = with lib; {
     description = "PEP 561 Typing Stubs for PyGObject";
     homepage = "https://github.com/pygobject/pygobject-stubs";
