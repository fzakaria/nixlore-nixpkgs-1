From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.0.19 -> 0.0.27
Date: Sun, 19 Nov 2023 04:58:57 +0000
Message-ID: <268410.c1817746435@nixpkgs.nixlore.dev>
In-Reply-To: <268410@nixpkgs.nixlore.dev>
References: <268410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268410#issuecomment-1817746435
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind adding to following to fix the darwin build?
```diff
diff --git i/pkgs/applications/terminal-emulators/rio/default.nix w/pkgs/applications/terminal-emulators/rio/default.nix
index 314e127b6a44..6ebd8f6f521d 100644
--- i/pkgs/applications/terminal-emulators/rio/default.nix
+++ w/pkgs/applications/terminal-emulators/rio/default.nix
@@ -30,7 +30,7 @@
 let
   rlinkLibs = if stdenv.isDarwin then [
     darwin.libobjc
-    darwin.apple_sdk.frameworks.AppKit
+    darwin.apple_sdk_11_0.frameworks.AppKit
   ] else [
     (lib.getLib gcc-unwrapped)
     fontconfig
@@ -62,8 +62,8 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     ncurses
-    cmake
   ] ++ lib.optionals stdenv.isLinux [
+    cmake
     pkg-config
     autoPatchelfHook
   ];
```
