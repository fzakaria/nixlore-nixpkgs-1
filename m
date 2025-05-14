From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bic: 1.0.0 -> 1.0.0-unstable-2022-02-16
Date: Wed, 14 May 2025 12:40:48 +0000
Message-ID: <406994.r2840027895@nixpkgs.nixlore.dev>
In-Reply-To: <406994@nixpkgs.nixlore.dev>
References: <406994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406994#pullrequestreview-2840027895
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(to complete the above comment) There is an issue with gcc resolution:
![image](https://github.com/user-attachments/assets/e2066cb6-5c2e-4e34-94c6-5bef44ade654)
 
```diff
diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
index de9a85886e2c..73389d27237f 100644
--- a/pkgs/by-name/bi/bic/package.nix
+++ b/pkgs/by-name/bi/bic/package.nix
@@ -10,9 +10,10 @@
   bison,
   libffi,
   pkg-config,
+  gcc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bic";
   version = "1.0.0-unstable-2022-02-16";
 
@@ -37,6 +38,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  postPatch = ''
+    substituteInPlace src/preprocess.c \
+      --replace-fail "gcc" "${lib.getExe gcc}"
+  '';
+
   meta = {
     description = "C interpreter and API explorer";
     mainProgram = "bic";
```
or
```diff
diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
index de9a85886e2c..3f53e2af9047 100644
--- a/pkgs/by-name/bi/bic/package.nix
+++ b/pkgs/by-name/bi/bic/package.nix
@@ -10,9 +10,11 @@
   bison,
   libffi,
   pkg-config,
+  makeWrapper,
+  gcc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bic";
   version = "1.0.0-unstable-2022-02-16";
 
@@ -35,8 +37,14 @@ stdenv.mkDerivation rec {
     flex
     libffi
     pkg-config
+    makeWrapper
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/bic \
+      --prefix PATH : ${lib.makeBinPath gcc}
+  '';
+
   meta = {
     description = "C interpreter and API explorer";
     mainProgram = "bic";
```

fixes the issue, but it still breaks when changing the env (eg, entering a nix-shell):

![image](https://github.com/user-attachments/assets/07f31a7e-dde2-4a1d-b6b3-a1fb21292cf6)
