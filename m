From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Tue, 12 Nov 2024 16:32:19 +0000
Message-ID: <325566.c2471003858@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#issuecomment-2471003858
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update:
```diff
diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 094d65b316ad..a6a1370646ca 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -1,10 +1,11 @@
 { lib, stdenv, fetchFromGitHub
 , cmake, pkg-config, sphinx, python3Packages
-, glib, pcre, pcre2
-, libmysqlclient, libressl
-, zlib, zstd, nix-update-script, util-linux
+, glib, pcre, pcre2, util-linux
+, libsysprof-capture, libmysqlclient, libressl
+, zlib, zstd
 , libselinux, libsepol
-, testers, versionCheckHook, mydumper }:
+, nix-update-script, testers, versionCheckHook, mydumper
+}:

 stdenv.mkDerivation rec {
   pname = "mydumper";
@@ -27,12 +28,13 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;

   buildInputs = [
-    glib pcre pcre2
-    libmysqlclient libressl
-    zlib zstd util-linux
+    glib pcre pcre2 util-linux
+    libmysqlclient libressl libsysprof-capture
+    zlib zstd
   ] ++ lib.optionals stdenv.isLinux [ libselinux libsepol ];

   cmakeFlags = [
+    "-DBUILD_DOCS=ON"
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
     "-DMYSQL_INCLUDE_DIR=${lib.getDev libmysqlclient}/include/mysql"
   ];
@@ -57,6 +59,10 @@ stdenv.mkDerivation rec {
         --replace-fail "#  add_subdirectory(docs)" "add_subdirectory(docs)"
   '';

+  preBuild = ''
+    cp -r $src/docs/images ./docs
+  '';
+
   passthru.updateScript = nix-update-script { };

   # mydumper --version is checked in `versionCheckHook`
@@ -72,9 +78,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/mydumper/mydumper/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with maintainers; [
-      izorkin
-      michaelglass
-    ];
+    maintainers = with maintainers; [ izorkin michaelglass ];
   };
 }

```
