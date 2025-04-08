From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openct: unbreak, modernize
Date: Tue, 08 Apr 2025 11:22:45 +0000
Message-ID: <396964.c2786111559@nixpkgs.nixlore.dev>
In-Reply-To: <396964@nixpkgs.nixlore.dev>
References: <396964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396964#issuecomment-2786111559
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might as well fix the build inputs while we are here:
```diff
diff --git a/pkgs/by-name/op/openct/package.nix b/pkgs/by-name/op/openct/package.nix
index 2b25bf2614c5..1f222be31c3e 100644
--- a/pkgs/by-name/op/openct/package.nix
+++ b/pkgs/by-name/op/openct/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   pkg-config,
   pcsclite,
+  libtool,
   libusb-compat-0_1,
   doxygen,
   libxslt,
@@ -35,14 +36,16 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [
     autoreconfHook
+    doxygen
+    libxslt # xsltproc
     pkg-config
   ];
   buildInputs = [
     pcsclite
+    libtool # libltdl
     libusb-compat-0_1
-    doxygen
-    libxslt
   ];
+  strictDeps = true;

   preInstall = ''
     mkdir -p $out/etc
```
