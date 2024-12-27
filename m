From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wipe
Date: Fri, 27 Dec 2024 23:59:40 +0000
Message-ID: <368675.c2564103179@nixpkgs.nixlore.dev>
In-Reply-To: <368675@nixpkgs.nixlore.dev>
References: <368675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368675#issuecomment-2564103179
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

below diff makes it build for me. feel free to open a PR.

```diff
diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
index 98d7226e6f7e..d37739f691da 100644
--- a/pkgs/by-name/wi/wipe/package.nix
+++ b/pkgs/by-name/wi/wipe/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -13,6 +14,8 @@ stdenv.mkDerivation rec {
     sha256 = "180snqvh6k6il6prb19fncflf2jcvkihlb4w84sbndcv1wvicfa6";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   patches = [ ./fix-install.patch ];
 
   meta = with lib; {

```
