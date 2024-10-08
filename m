From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Tue, 08 Oct 2024 11:45:52 +0000
Message-ID: <325566.c2399619625@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#issuecomment-2399619625
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft patch:
```diff
diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
index 34c8da0117db..cac23e24d960 100644
--- a/pkgs/tools/backup/mydumper/default.nix
+++ b/pkgs/tools/backup/mydumper/default.nix
@@ -1,5 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, sphinx, glib, pcre
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, sphinx, glib, pcre, pcre2
 , libmysqlclient, libressl, zlib, zstd, nix-update-script, testers
+, util-linux, libselinux, libsepol
 , versionCheckHook, mydumper, }:

 stdenv.mkDerivation rec {
@@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;

-  buildInputs = [ glib pcre libmysqlclient libressl zlib zstd ];
+  buildInputs = [ glib pcre pcre2 libmysqlclient libressl zlib zstd util-linux libselinux libsepol ];

   cmakeFlags = [
     "-DCMAKE_SKIP_BUILD_RPATH=ON"


```
