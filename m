From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: Installation settings popup is not scrollable
Date: Wed, 30 Apr 2025 09:44:00 +0000
Message-ID: <402282.c2841414491@nixpkgs.nixlore.dev>
In-Reply-To: <402282@nixpkgs.nixlore.dev>
References: <402282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402282#issuecomment-2841414491
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/pull/4497 with Electron 35 (36 is not available in nixpkgs) and this issue is fixed:

Screenshot
![Image](https://github.com/user-attachments/assets/5757feca-7e58-40d9-8395-a32151f9ea30)

I'll try to install it on my laptop/pc where I game and try to find whether some other issues were introduced.

Diff
```diff
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index f51612b4fbcc..0500dd9e6a17 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -8,7 +8,7 @@
   python3,
   makeWrapper,
   # Upstream uses EOL Electron 31.  Use next oldest version.
-  electron_34,
+  electron_35,
   vulkan-helper,
   gogdl,
   legendary-heroic,
@@ -17,7 +17,7 @@
 }:
 
 let
-  electron = electron_34;
+  electron = electron_35;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "HeroicGamesLauncher";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-BnBzbbyi9cdO6W59cnY13hnhH+tjrTryTp9XIcERwh4=";
+    rev = "tech/electron-36";
+    hash = "sha256-m9OGYxFJV6AYQhJztTF2mLgGvae5jPn58UcMyLycZvI=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-2IQyXULgFoz0rFQ8SwERgMDzzo7pZ3DbqhwrWNYSwRo=";
+    hash = "sha256-Ripv0IZLKV8HyzkQ3n/TkeiUe9wQJZPGQiPmaA6bgek=";
   };
 
   nativeBuildInputs = [
```
