From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] janet: 1.31 -> 1.32.1
Date: Sun, 15 Oct 2023 03:16:06 +0000
Message-ID: <261147.c1763252690@nixpkgs.nixlore.dev>
In-Reply-To: <261147@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147#issuecomment-1763252690
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW r-ryantm can take over next time with this:

```patch
diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index 3c44239dc2fa..1de6b76e063f 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja }:
+{ lib, stdenv, fetchFromGitHub, meson, ninja, nix-update-script }:
 
 stdenv.mkDerivation rec {
   pname = "janet";
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
     $out/bin/janet -e '(+ 1 2 3)'
   '';
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     description = "Janet programming language";
     homepage = "https://janet-lang.org/";
```
