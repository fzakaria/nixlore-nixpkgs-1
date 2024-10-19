From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: 1.35 -> 1.36
Date: Sat, 19 Oct 2024 02:46:24 +0000
Message-ID: <348337.r2379198117@nixpkgs.nixlore.dev>
In-Reply-To: <348337@nixpkgs.nixlore.dev>
References: <348337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348337#pullrequestreview-2379198117
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix for the [darwin error](https://logs.ofborg.org/?key=nixos/nixpkgs.348337&attempt_id=c6913d68-e7ae-40d2-8875-c53f093214e2)

My proposed patch
```patch
diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
index 2a1732ef4fbf..aad3a1422302 100644
--- a/pkgs/development/libraries/quantlib/default.nix
+++ b/pkgs/development/libraries/quantlib/default.nix
@@ -2,7 +2,8 @@
 , stdenv
 , fetchFromGitHub
 , cmake
-, boost
+# boost (boost181) breaks on darwin
+, boost186
 }:

 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   };

   nativeBuildInputs = [ cmake ];
-  buildInputs = [ boost ];
+  buildInputs = [ boost186 ];

   # Required by RQuantLib, may be beneficial for others too
   cmakeFlags = [ "-DQL_HIGH_RESOLUTION_DATE=ON" ];
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Free/open-source library for quantitative finance";
     homepage = "https://quantlib.org";
+    changelog = "https://github.com/lballabio/QuantLib/releases/tag/v${finalAttrs.version}";
     platforms = platforms.unix;
     license = licenses.bsd3;
     maintainers = [ maintainers.kupac ];
```
_How to apply (pick one):_

a. `curl -L "https://gist.github.com/pbsds/8456d96915252bd03d114d9bfb46249c/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
