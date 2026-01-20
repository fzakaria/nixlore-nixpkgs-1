From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Tue, 20 Jan 2026 19:19:48 +0000
Message-ID: <334195.c3774548594@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-3774548594
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found an issue where using pkgconf (which we use at work by default), udev is unable to be found. But switching to pkg-config it works fine. For example, a build failed for a Rust-based tool, and this is the patch that fixed it:
```patch
--- a/nix/default.nix
+++ b/nix/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   craneLib,
   udev,
-  pkgconf,
+  pkg-config,
 }:
 let
   fs = lib.fileset;
@@ -27,7 +27,7 @@
     strictDeps = true;
 
     nativeBuildInputs = lib.optionals stdenv.hostPlatform.isUnix [
-      pkgconf
+      pkg-config
     ];
 
     buildInputs = lib.optionals stdenv.hostPlatform.isUnix [
```

The only pkg-config-based dep is udev.
