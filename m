From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aescrypt: 3.16 -> 4.3.1
Date: Sun, 29 Jun 2025 05:14:52 +0000
Message-ID: <420919.patch.b29fcbbeb672@nixpkgs.nixlore.dev>
In-Reply-To: <420919@nixpkgs.nixlore.dev>
References: <420919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420919/commits/b29fcbbeb6723677f49e93da668d4eb116214a1b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aescrypt/package.nix | 138 ++++++++++++++++++++++-----
 1 file changed, 116 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ae/aescrypt/package.nix b/pkgs/by-name/ae/aescrypt/package.nix
index 14cbc18efac5..00075084a6f5 100644
--- a/pkgs/by-name/ae/aescrypt/package.nix
+++ b/pkgs/by-name/ae/aescrypt/package.nix
@@ -1,43 +1,137 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  cmake,
   libiconv,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
-  version = "3.16";
+let
+  terrapaneRepos = [
+    {
+      name = "aescrypt_engine";
+      tag = "v4.1.0";
+      hash = "sha256-Vcsumh3/vJftMqZGBThJUNgRrxnaRWID3tntN9qf/bg=";
+    }
+    {
+      name = "program_options";
+      tag = "v1.0.2";
+      hash = "sha256-vymbD64K8f3wuY3W5QAKQ+gIbDxhZwnoItOkRbg7j9M=";
+    }
+    {
+      name = "conio";
+      tag = "v1.0.3";
+      hash = "sha256-nXRz0pjH3gSDH2VPz7ECb8lQ/tgDHcWEFON+eqzfWCA=";
+    }
+    {
+      name = "logger";
+      tag = "v1.0.5";
+      hash = "sha256-L/PJ3Gn0dyb1qNS/JTRLoaRNAA92p0J/f+8OAUh0768=";
+    }
+    {
+      name = "secutil";
+      tag = "v1.0.6";
+      hash = "sha256-4mDiTDY7++GJB/2v8oli/MV6pTjoSLgfjeX/Jyi1nEI=";
+    }
+    {
+      name = "random";
+      tag = "v1.0.2";
+      hash = "sha256-VJmZhYFA4UBzDjQIcuHWN6MwDBXZULuTbQA4xzA8wnk=";
+    }
+    {
+      name = "charutil";
+      tag = "v1.0.3";
+      hash = "sha256-yXZhVLJqX0anFDjLwxGbdyZ8Z8kkcWHjHy2p6NBX6LM=";
+    }
+    {
+      name = "libaes";
+      tag = "v1.1.0";
+      hash = "sha256-a3A3WNsnvjQhlR0eNj0AEp7MrNMiNFVgotEkQnc3usM=";
+    }
+    {
+      name = "libhash";
+      tag = "v1.0.7";
+      hash = "sha256-O3rzbBPPEQEzI5+OtIk7zesfyzvpjPJiioF5DMFbZHg=";
+    }
+    {
+      name = "libkdf";
+      tag = "v1.0.7";
+      hash = "sha256-7FkPs9kUQ80lj3WkK3z56cwOT597dUBou0VDZfYteVo=";
+    }
+    {
+      name = "bitutil";
+      tag = "v1.0.2";
+      hash = "sha256-V3/G8lTw1tYAYsjgehjbGXeOfnpdPtzFY5XdLEHtAl4=";
+    }
+  ];
+
+  fetchedRepos =
+    lib.mapAttrs
+      (
+        _: r:
+        fetchFromGitHub {
+          owner = "terrapane";
+          repo = r.name;
+          tag = r.tag;
+          hash = r.hash;
+        }
+      )
+      (
+        lib.listToAttrs (
+          map (r: {
+            name = r.name;
+            value = r;
+          }) terrapaneRepos
+        )
+      );
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "4.3.1";
   pname = "aescrypt";
 
-  src = fetchurl {
-    url = "https://www.aescrypt.com/download/v3/linux/aescrypt-${version}.tgz";
-    sha256 = "sha256-4uGS0LReq5dI7+Wel7ZWzFXx+utZWi93q4TUSw7AhNI=";
+  src = fetchFromGitHub {
+    owner = "terrapane";
+    repo = "aescrypt_cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9yhf13P2kCMmRpjdIyR4eA8ZIimPvxJtNs0BnR0UdmQ=";
   };
 
-  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
-
-  preBuild = ''
-    substituteInPlace src/Makefile --replace "CC=gcc" "CC?=gcc"
-    cd src
+  postPatch = ''
+    ${lib.concatMapStringsSep "\n" (r: ''
+      cp --recursive --no-preserve=mode ${fetchedRepos.${r}} dependencies/${r}
+    '') (lib.attrNames fetchedRepos)}
   '';
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp aescrypt $out/bin
-    cp aescrypt_keygen $out/bin
-  '';
+  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
+
+  nativeBuildInputs = [ cmake ];
 
   buildInputs = [ libiconv ];
 
-  meta = with lib; {
+  cmakeFlags = lib.flatten [
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-Daescrypt_cli_BUILD_TESTS=ON"
+    "-Daescrypt_ENABLE_LICENSE_MODULE=OFF"
+    (lib.concatMapStringsSep "\n" (
+      repo: "-DFETCHCONTENT_SOURCE_DIR_${lib.toUpper repo.name}=../dependencies/${repo.name}"
+    ) terrapaneRepos)
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "--version";
+
+  meta = {
     description = "Encrypt files with Advanced Encryption Standard (AES)";
     homepage = "https://www.aescrypt.com/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
       lovek323
       qknight
     ];
-    platforms = lib.platforms.all;
-    hydraPlatforms = with platforms; unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
