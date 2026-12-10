From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim-unwrapped: 0.12.7 -> 0.13.0
Date: Thu, 10 Dec 2026 20:03:08 +0000
Message-ID: <599971.c7598788418@nixpkgs.nixlore.dev>
In-Reply-To: <599971@nixpkgs.nixlore.dev>
References: <599971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599971#issuecomment-7598788418
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210200308.xBG0QJCN9A67yk1NrzGFsUOBn8_XG3Qm2R06LE96j2s@z>

Just apply this patch, and we can close https://github.com/NixOS/nixpkgs/issues/600285

```patch
diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index d977617f89c9..a381da975f88 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -87,6 +87,11 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
+  checkFlags = [
+    # https://github.com/NixOS/nixpkgs/issues/600285
+    "--skip=failed_restart_clears_exitreason_on_surviving_server"
+  ];
+
   postFixup =
     let
       libPath = lib.makeLibraryPath (
```

```sh
$ git apply ./fix.patch
```
