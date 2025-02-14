From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] positron-bin: 2024.11.0-116 -> 2025.02.0-137
Date: Fri, 14 Feb 2025 20:33:23 +0000
Message-ID: <373551.r2618748884@nixpkgs.nixlore.dev>
In-Reply-To: <373551@nixpkgs.nixlore.dev>
References: <373551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373551#pullrequestreview-2618748884
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I noticed today that I can't save files in the editor on NixOS. Instead of opening up a file browser pop-up, the program crashes with the error: "No GSettings schemas are installed on the system." The fix seems to be just to add `wrapGAppsHook` to `nativeBuildInputs`.

```patch
diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 0e4b9f0a1283..ccf62f2e88a3 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -17,6 +17,7 @@
   patchelf,
   stdenv,
   systemd,
+  wrapGAppsHook,
   xorg,
 }:
 let
@@ -64,6 +65,7 @@ stdenv.mkDerivation {
     lib.optionals stdenv.hostPlatform.isLinux [
       autoPatchelfHook
       dpkg
+      wrapGAppsHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       _7zz
```
