From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adtool: remove
Date: Tue, 02 Jan 2024 10:46:10 +0000
Message-ID: <277648.c1873867197@nixpkgs.nixlore.dev>
In-Reply-To: <277648@nixpkgs.nixlore.dev>
References: <277648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277648#issuecomment-1873867197
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll do up a PR that fixes adtool, but here's a patch for the impatient.

```diff
diff --git a/pkgs/tools/admin/adtool/default.nix b/pkgs/tools/admin/adtool/default.nix
index 62d6fa3803e3..9e5f93366a0e 100644
--- a/pkgs/tools/admin/adtool/default.nix
+++ b/pkgs/tools/admin/adtool/default.nix
@@ -1,46 +1,64 @@
-{ lib, stdenv, fetchurl, openldap }:
+{ lib, stdenv, fetchFromGitHub, fetchurl, db, openldap }:
 
-stdenv.mkDerivation rec {
+let
+  openldap' = openldap.overrideAttrs (old: rec {
+    version = "2.4.59";
+    src = fetchurl {
+      url = "https://www.openldap.org/software/download/OpenLDAP/openldap-release/openldap-${version}.tgz";
+      hash = "sha256-mfN9Z0fYggbEcAZ+2mJNXkjBAR6UPsCrIXuuhxLiLzQ=";
+    };
+    buildInputs = old.buildInputs ++ [ db ];
+    extraContribModules = [ "passwd/sha2" "passwd/pbkdf2" ];
+    # tests are slow and there is not much point in running them when we have pinned this version
+    doCheck = false;
+    # patchelf gets confused and adds libraries found under /build to RPATH
+    preFixup = ''
+      rm -r libraries/*/.libs
+    '' + old.preFixup;
+  });
+
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "adtool";
-  version = "1.3.3";
+  version = "1.3.3.20180426";
 
-  src = fetchurl {
-    url = "https://gp2x.org/adtool/${pname}-${version}.tar.gz";
-    sha256  = "1awmpjamrwivi69i0j2fyrziy9s096ckviqd9c4llc3990mfsn4n";
+  src = fetchFromGitHub {
+    owner = "blroot";
+    repo = "adtool";
+    rev = "4159ddec386db9d6545fe5a386686638553bc6af";
+    hash = "sha256-LSTn1f/A9rFv7MgmkF+tMFchGNmilDJ6ahj9b4DkHS0=";
   };
 
+  postPatch = ''
+    substituteInPlace src/lib/active_directory.c \
+      --replace 'AD_CONFIG_FILE SYSCONFDIR "/adtool.cfg"' 'AD_CONFIG_FILE "/etc/adtool.cfg"'
+  '';
+
   configureFlags = [
     "--sysconfdir=/etc"
   ];
 
   installFlags = [
-    "sysconfdir=$(out)/etc"
+    "sysconfdir=$(out)/share/doc/${finalAttrs.pname}"
   ];
 
-  buildInputs = [ openldap ];
+  buildInputs = [ openldap' ];
 
-  # Workaround build failure on -fno-common toolchains like upstream
-  # gcc-10. Otherwise build fails as:
-  #   ld: ../../src/lib/libactive_directory.a(active_directory.o):/build/adtool-1.3.3/src/lib/active_directory.h:31:
-  #     multiple definition of `system_config_file'; adtool.o:/build/adtool-1.3.3/src/tools/../../src/lib/active_directory.h:31: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  # it doesn't otherwise find the openldap libraries
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${lib.getDev openldap'}/include";
+    NIX_LDFLAGS = "-L${lib.getLib openldap'}/lib";
+  };
 
   enableParallelBuilding = true;
 
-  postInstall = ''
-    mkdir -p $out/share/doc/adtool
-    mv $out/etc/* $out/share/doc/adtool
-    rmdir $out/etc
-  '';
-
   # It requires an LDAP server for tests
   doCheck = false;
 
   meta = with lib; {
     description = "Active Directory administration utility for Unix";
     homepage = "https://gp2x.org/adtool";
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     maintainers = with maintainers; [ peterhoeg ];
-    broken = true; # does not link against recent libldap versions and unmaintained since 2017
   };
-}
+})
```
