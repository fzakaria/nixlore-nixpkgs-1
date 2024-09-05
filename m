From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glamoroustoolkit: 1.0.11 -> 1.0.42
Date: Thu, 05 Sep 2024 13:09:15 +0000
Message-ID: <339709.c2331641418@nixpkgs.nixlore.dev>
In-Reply-To: <339709@nixpkgs.nixlore.dev>
References: <339709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339709#issuecomment-2331641418
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little suggestion:

```diff
diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
index dc057c7dc700..7410fdc7617b 100644
--- a/pkgs/development/tools/glamoroustoolkit/default.nix
+++ b/pkgs/development/tools/glamoroustoolkit/default.nix
@@ -1,5 +1,5 @@
 { lib
-, pkgs
+, zenity
 , stdenv
 , fetchzip
 , fetchurl
@@ -87,7 +87,7 @@ preFixup = let
       stdenv.cc.cc.lib
     ];
     binPath = lib.makeBinPath [
-      pkgs.gnome.zenity   # File selection dialog
+      zenity   # File selection dialog
     ];
   in ''
     chmod +x $out/lib/*.so
```
