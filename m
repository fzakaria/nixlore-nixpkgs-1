From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vintage story fails to capture mouse on wayland
Date: Fri, 21 Jun 2024 18:45:07 +0000
Message-ID: <265817.c2183278901@nixpkgs.nixlore.dev>
In-Reply-To: <265817@nixpkgs.nixlore.dev>
References: <265817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265817#issuecomment-2183278901
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/games/vintagestory/default.nix b/pkgs/games/vintagestory/default.nix
index b32417d7754b..36be4cb099cb 100644
--- a/pkgs/games/vintagestory/default.nix
+++ b/pkgs/games/vintagestory/default.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , makeDesktopItem
 , copyDesktopItems
+, autoPatchelfHook
 , xorg
 , gtk2
 , sqlite
@@ -15,6 +16,7 @@
 , libglvnd
 , pipewire
 , libpulseaudio
+, wayland
 , dotnet-runtime_7
 }:
 
@@ -28,9 +30,15 @@ stdenv.mkDerivation rec {
   };
 
 
-  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
+  nativeBuildInputs = [ makeWrapper copyDesktopItems autoPatchelfHook ];
 
-  buildInputs = [ dotnet-runtime_7 ];
+  buildInputs = [
+    dotnet-runtime_7
+
+    wayland
+    xorg.libX11
+    stdenv.cc.cc.lib
+  ];
 
   runtimeLibs = lib.makeLibraryPath ([
     gtk2
```

Does not fix it
