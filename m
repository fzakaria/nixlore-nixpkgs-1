From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: macos support
Date: Mon, 17 Jun 2024 09:58:46 +0000
Message-ID: <319825.c2172938133@nixpkgs.nixlore.dev>
In-Reply-To: <319825@nixpkgs.nixlore.dev>
References: <319825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319825#issuecomment-2172938133
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> x86_64-darwin build seems to be borked? would be cool if someone tested, i'd then mark it as broken (i don't have an intel mac to test locally nor fix)

We probably need force it to use the 11.0 apple SDK, (which is the default on aarch64) (x86_64 has version 10.12 by default)

You could do something like this:
```diff
diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index d0246b59a61b..aa4a59ac0e55 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  overrideSDK,
   fetchFromGitHub,
   libsForQt5,
   cmake,
@@ -72,8 +73,10 @@ let
       install -Dm644 ${file} "$install_dir/${filename}"
     '') geodata
   );
+
+  stdenv' = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv'.mkDerivation (finalAttrs: {
   pname = "nekoray";
   version = "3.26";
```

This is a bit hack-y, but if we want to keep the package inside `pkgs/by-name` I don't know other solutions.

If we don't care about staying in `pkgs/by-name` then we could do `nekoray = darwin.apple_sdk_11_0.callPackage ../path/to/nekoray { };`
