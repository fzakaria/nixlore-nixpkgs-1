From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: patch out fp.h for math.h
Date: Mon, 11 Nov 2024 07:36:20 +0000
Message-ID: <355140.c2467432517@nixpkgs.nixlore.dev>
In-Reply-To: <355140@nixpkgs.nixlore.dev>
References: <355140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355140#issuecomment-2467432517
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this:

```patch
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0dadaeeaf916..9f636dcc9718 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -322,10 +322,6 @@ stdenv.mkDerivation (finalAttrs: ({
   ]
     ++ (
       if stdenv.hostPlatform.isDarwin then [
-      "-no-fontconfig"
-      "-qt-freetype"
-      "-qt-libpng"
-      "-no-framework"
     ] else [
       "-rpath"
     ] ++ [
```

And it seems to build just fine.
