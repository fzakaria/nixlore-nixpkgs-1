From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 5.2.0 -> 6.0.1
Date: Thu, 19 Oct 2023 15:50:28 +0000
Message-ID: <261203.c1771269405@nixpkgs.nixlore.dev>
In-Reply-To: <261203@nixpkgs.nixlore.dev>
References: <261203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261203#issuecomment-1771269405
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind trying the following?
```diff
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -22,6 +22,7 @@
 
 let
   broker = callPackage ./broker { };
+  python = python3.withPackages (p: [ p.gitpython p.semantic-version ]);
 in
 stdenv.mkDerivation rec {
   pname = "zeek";
@@ -43,7 +44,6 @@ stdenv.mkDerivation rec {
     cmake
     file
     flex
-    python3
   ];
 
   buildInputs = [
@@ -54,13 +54,13 @@ stdenv.mkDerivation rec {
     libpcap
     ncurses
     openssl
+    python
     swig
     zlib
   ] ++ lib.optionals stdenv.isLinux [
     libkqueue
   ] ++ lib.optionals stdenv.isDarwin [
     gettext
-    python3
   ];
```
