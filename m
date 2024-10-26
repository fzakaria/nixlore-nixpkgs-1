From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] adds aarch64-darwin to jameica
Date: Sat, 26 Oct 2024 01:12:53 +0000
Message-ID: <351309.r2397008623@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309#pullrequestreview-2397008623
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding `aarch64-darwin` to the `meta.platforms` isn't enough; you need to extend `swtSystem` by adding a check for `aarch64-darwin` so it can copy the native jar file instead of using the `x86_darwin`, which requires Rosetta

This is what you will need to do:

```diff
diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
index 32cbcf088c51..adb3d91c828b 100644
--- a/pkgs/applications/office/jameica/default.nix
+++ b/pkgs/applications/office/jameica/default.nix
@@ -24,6 +24,7 @@ let
     else if stdenv.hostPlatform.system == "x86_64-linux" then "linux64"
     else if stdenv.hostPlatform.system == "aarch64-linux" then "linux-arm64"
     else if stdenv.hostPlatform.system == "x86_64-darwin" then "macos64"
+    else if stdenv.hostPlatform.system == "aarch64-darwin" then "macos-aarch64"
     else throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
   desktopItem = makeDesktopItem {
```
