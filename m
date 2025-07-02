From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Wed, 02 Jul 2025 01:48:17 +0000
Message-ID: <408461.c3026072830@nixpkgs.nixlore.dev>
In-Reply-To: <408461@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#issuecomment-3026072830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, I no longer wish to be in the `meta.maintainers` list and some other nits for simplicity.

```diff
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index b3162d382484..d564551b5dd7 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -22,9 +22,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 y-cruncher -t $out/lib/y-cruncher/
-    find Binaries/ -name "*~*" -printf '"Binaries/%f"\n' | xargs install -Dm755 -t $out/lib/y-cruncher/Binaries/
+    install -Dm755 Binaries/*~* -t $out/lib/y-cruncher/Binaries/
     install -Dm644 Binaries/Digits/*.txt -t $out/lib/y-cruncher/Binaries/Digits/
     install -Dm644 Custom\ Formulas/*.cfg -t $out/lib/y-cruncher/Custom\ Formulas/
+    makeWrapper $out/lib/y-cruncher/y-cruncher $out/bin/y-cruncher
 
     install -Dm644 "Command Lines.txt" -t $out/share/doc/y-cruncher/
     install -Dm644 "Read Me.txt" -t $out/share/doc/y-cruncher/
@@ -32,8 +33,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 Binaries/*.txt -t $out/share/doc/y-cruncher/
     install -Dm644 Custom\ Formulas/#README.txt -t $out/share/doc/y-cruncher/
 
-    makeWrapper $out/lib/y-cruncher/y-cruncher $out/bin/y-cruncher
-
     runHook postInstall
   '';
 
@@ -66,7 +65,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [
       savalet
-      normalcea
     ];
     mainProgram = "y-cruncher";
     platforms = [ "x86_64-linux" ];
```
