From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sat, 23 Mar 2024 00:09:41 +0000
Message-ID: <284010.c2016203872@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2016203872
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 0796f550b660..f58828e245ec 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, makeFontsConf
 , curl
 , pkg-config
 , protobuf
@@ -128,10 +130,12 @@ rustPlatform.buildRustPackage rec {

   env = {
     ZSTD_SYS_USE_PKG_CONFIG = true;
+    FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ "${src}/assets/fonts/zed-mono" "${src}/assets/fonts/zed-sans" ]; };
   };

   postFixup = lib.optionalString stdenv.isLinux ''
     patchelf --add-rpath ${vulkan-loader}/lib $out/bin/*
+    patchelf --add-rpath ${wayland}/lib $out/bin/*
   '';

   # Fail with "unimplemented error"
```

There's a `FONTCONFIG_FILE` that allows tests to pass. The wayland lib makes it run on my Plasma  Wayland setup with both the wayland and the X11 backends. The current release panics on wayland when you move the cursor over it, though, and the preview release has broken font selection on Linux.
