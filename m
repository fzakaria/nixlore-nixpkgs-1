From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Fri, 06 Jun 2025 02:10:27 +0000
Message-ID: <408461.r2903575415@nixpkgs.nixlore.dev>
In-Reply-To: <408461@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#pullrequestreview-2903575415
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Remove relative symlink and use makeBinaryWrapper instead.
- Remove use of "$out" to $out.

```diff
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index 5a42536fb441..b3162d382484 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  makeBinaryWrapper,
   nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,25 +14,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";
   };

+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
   installPhase = ''
     runHook preInstall

-    install -Dm755 y-cruncher -t "$out"/lib/y-cruncher/
-    find Binaries/ -name "*~*" -printf '"Binaries/%f"\n' | xargs install -Dm755 -t "$out"/lib/y-cruncher/Binaries/
-    install -Dm644 Binaries/Digits/*.txt -t "$out"/lib/y-cruncher/Binaries/Digits/
-    install -Dm644 Custom\ Formulas/*.cfg -t "$out"/lib/y-cruncher/Custom\ Formulas/
+    install -Dm755 y-cruncher -t $out/lib/y-cruncher/
+    find Binaries/ -name "*~*" -printf '"Binaries/%f"\n' | xargs install -Dm755 -t $out/lib/y-cruncher/Binaries/
+    install -Dm644 Binaries/Digits/*.txt -t $out/lib/y-cruncher/Binaries/Digits/
+    install -Dm644 Custom\ Formulas/*.cfg -t $out/lib/y-cruncher/Custom\ Formulas/

-    mkdir -p "$out"/bin/
-    echo "#!/bin/bash" > "$out"/bin/y-cruncher
-    echo "exec ${placeholder "out"}/lib/y-cruncher/y-cruncher \$@" >> "$out"/bin/y-cruncher
-    chmod 755 "$out"/bin/y-cruncher
-    patchShebangs "$out"/bin/y-cruncher
+    install -Dm644 "Command Lines.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Read Me.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Username.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 Binaries/*.txt -t $out/share/doc/y-cruncher/
+    install -Dm644 Custom\ Formulas/#README.txt -t $out/share/doc/y-cruncher/

-    install -Dm644 "Command Lines.txt" -t "$out"/share/doc/y-cruncher/
-    install -Dm644 "Read Me.txt" -t "$out"/share/doc/y-cruncher/
-    install -Dm644 "Username.txt" -t "$out"/share/doc/y-cruncher/
-    install -Dm644 Binaries/*.txt -t "$out"/share/doc/y-cruncher/
-    install -Dm644 Custom\ Formulas/#README.txt -t "$out"/share/doc/y-cruncher/
+    makeWrapper $out/lib/y-cruncher/y-cruncher $out/bin/y-cruncher

     runHook postInstall
   '';

```
