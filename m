From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Sun, 27 Jul 2025 19:06:00 +0000
Message-ID: <418255.c3124666848@nixpkgs.nixlore.dev>
In-Reply-To: <418255@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#issuecomment-3124666848
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build the docs with the following patch:
```diff
diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index ddd7a6db0d..6c00e445e1 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -16,6 +16,12 @@
   meson,
   pkg-config,
   systemdMinimal,
+  libxslt,
+  libxml2,
+  docbook_xsl_ns,
+  docbook5,
+  findXMLCatalogs,
+  w3m-batch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,8 +49,8 @@
 
   outputs = [
     "out"
-    # "doc"
-    # "man"
+    "doc"
+    "man"
     # "modules"
   ];
 
@@ -57,6 +63,13 @@
     ninja
     pkg-config
     gettext
+
+    libxslt
+    libxml2
+    w3m-batch
+    findXMLCatalogs
+    docbook_xsl_ns
+    docbook5
   ];
 
   buildInputs = [
@@ -71,6 +84,7 @@
 
   enableParallelBuilding = true;
 
+  mesonAutoFeatures = "auto";
   mesonFlags = [
     (lib.mesonEnable "logind" stdenv.buildPlatform.isLinux)
     (lib.mesonEnable "audit" stdenv.buildPlatform.isLinux)
@@ -81,7 +95,6 @@
     (lib.mesonEnable "elogind" false)
     (lib.mesonEnable "selinux" false)
     (lib.mesonEnable "nis" false)
-    (lib.mesonEnable "docs" false)
     (lib.mesonBool "xtests" false)
     (lib.mesonBool "examples" false)
   ];
```
