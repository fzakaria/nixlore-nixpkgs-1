From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Wed, 20 Dec 2023 23:14:08 +0000
Message-ID: <275544.c1865262914@nixpkgs.nixlore.dev>
In-Reply-To: <275544@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#issuecomment-1865262914
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm missing something but it (libvpl and obs-studio) still builds when I apply this patch:

```diff
diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
index 32ec7bf4fcc9..ef84a9193ce7 100644
--- a/pkgs/by-name/li/libvpl/package.nix
+++ b/pkgs/by-name/li/libvpl/package.nix
@@ -1,11 +1,6 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, wayland
-, wayland-protocols
-, xorg
-, libva
-, libdrm
 , cmake
 , pkg-config
 }:
@@ -26,16 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [
-    wayland
-    wayland-protocols
-    xorg.libxcb
-    xorg.libX11
-    xorg.libpciaccess
-    libva
-    libdrm
-  ];
-
   cmakeFlags = [
       "-DCMAKE_BUILD_TYPE=Release"
       "-DCMAKE_INSTALL_LIBDIR=lib"
```

This script from upstream seems to imply these dependencies are only needed when building the tools, which we disabled: https://github.com/intel/libvpl/blob/v2.10.1/script/bootstrap#L25-L34
