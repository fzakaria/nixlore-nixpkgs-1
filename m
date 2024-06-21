From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: fix build
Date: Fri, 21 Jun 2024 22:41:23 +0000
Message-ID: <321616.c2183550312@nixpkgs.nixlore.dev>
In-Reply-To: <321616@nixpkgs.nixlore.dev>
References: <321616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321616#issuecomment-2183550312
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is the best fix, given https://github.com/NixOS/nixpkgs/pull/319766
And a developer on `gamescope`:
> Packagers have GOT to stop applying random patches/defines where they change the version of submodules to use system packages [...]

I manually added a `patchShebangs` like this:

```diff
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 4a07becaedc0..e49719d3fa66 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -3,6 +3,8 @@
 , meson
 , pkg-config
 , ninja
+, python3
+, edid-decode
 , xorg
 , libdrm
 , libei
@@ -60,8 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # We can't substitute the patch itself because substituteAll is itself a derivation,
   # so `placeholder "out"` ends up pointing to the wrong place
+  #
+  # We need to patch the shebangs like in the main `libdisplay-info` build
   postPatch = ''
     substituteInPlace src/reshade_effect_manager.cpp --replace "@out@" "$out"
+    patchShebangs subprojects/libdisplay-info/tool/gen-search-table.py
   '';
 
   mesonFlags = [
@@ -82,6 +87,11 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     pkg-config
     ninja
+
+    # For `libdisplay-info`
+    python3
+    hwdata
+    edid-decode
   ] ++ lib.optionals enableExecutable [
     makeBinaryWrapper
     glslang
```
