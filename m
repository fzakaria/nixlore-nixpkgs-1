From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK3{1,2}: use new darwin sdk pattern
Date: Wed, 01 Jan 2025 12:20:25 +0000
Message-ID: <369685.c2566985694@nixpkgs.nixlore.dev>
In-Reply-To: <369685@nixpkgs.nixlore.dev>
References: <369685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369685#issuecomment-2566985694
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `libpng` to `buildInputs` seems to fix the `wxGTK31`
```diff
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
index fdc8c6703848..267f1f720787 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK31.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
@@ -11,6 +11,7 @@
   libXinerama,
   libXtst,
   libXxf86vm,
+  libpng,
   pkg-config,
   xorgproto,
   compat28 ? false,
@@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional withMesa libGLU
     ++ lib.optional (withWebKit && !stdenv.hostPlatform.isDarwin) webkitgtk_4_0
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libpng
       setfile
     ];

```

https://hydra.nixos.org/build/282153675/nixlog/3
