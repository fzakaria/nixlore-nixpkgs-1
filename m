From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.9.1 -> 4.10
Date: Thu, 30 May 2024 14:12:59 +0000
Message-ID: <315714.rc1620807686@nixpkgs.nixlore.dev>
In-Reply-To: <315714.rc1620580824@nixpkgs.nixlore.dev>
References: <315714@nixpkgs.nixlore.dev> <315714.rc1620580824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315714#discussion_r1620807686
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
> @@ -39,7 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    doctest
> +    fmt
> +    perl
> +    xxHash
> +  ];
>    buildInputs = [ zstd ];
>  
>    cmakeFlags = [

Oh yep - good points! It looks like only `xxHash` & `fmt` should be moved to `buildInputs` though. `doctest` is only used for tests, so it should be moved to `nativeCheckInputs`:

```patch
diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index dc0ada850153..b582be98fbe2 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -6,13 +6,14 @@
   binutils,
   asciidoctor,
   cmake,
-  doctest,
-  fmt,
   perl,
+  fmt,
+  hiredis,
+  xxHash,
   zstd,
   bashInteractive,
+  doctest,
   xcodebuild,
-  xxHash,
   makeWrapper,
   nix-update-script,
 }:
@@ -49,24 +50,24 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     asciidoctor
     cmake
-    doctest
-    fmt
     perl
-    xxHash
   ];
-  buildInputs = [ zstd ];
 
-  cmakeFlags = [
-    # Build system does not autodetect redis library presence.
-    # Requires explicit flag.
-    "-DREDIS_STORAGE_BACKEND=OFF"
+  buildInputs = [
+    fmt
+    hiredis
+    xxHash
+    zstd
   ];
 
+  cmakeFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-DENABLE_TESTING=OFF";
+
   doCheck = true;
   nativeCheckInputs = [
     # test/run requires the compgen function which is available in
     # bashInteractive, but not bash.
     bashInteractive
+    doctest
   ] ++ lib.optional stdenv.isDarwin xcodebuild;
 
   checkPhase =
```
