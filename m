From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Sat, 31 May 2025 16:53:28 +0000
Message-ID: <408461.r2884330063@nixpkgs.nixlore.dev>
In-Reply-To: <408461@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#pullrequestreview-2884330063
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Removes erroneous quotations around `$out` and simplifies the installPhase using a symlink instead of a hastily constructed bash exec wrapper. 

```patch
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index 5a42536fb441..0e0b5d0035e6 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -16,22 +16,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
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
+    mkdir -p $out/bin/
+    ln -s $out/lib/y-cruncher/y-cruncher $out/bin/y-cruncher
 
-    install -Dm644 "Command Lines.txt" -t "$out"/share/doc/y-cruncher/
-    install -Dm644 "Read Me.txt" -t "$out"/share/doc/y-cruncher/
-    install -Dm644 "Username.txt" -t "$out"/share/doc/y-cruncher/
-    install -Dm644 Binaries/*.txt -t "$out"/share/doc/y-cruncher/
-    install -Dm644 Custom\ Formulas/#README.txt -t "$out"/share/doc/y-cruncher/
+    install -Dm644 "Command Lines.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Read Me.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 "Username.txt" -t $out/share/doc/y-cruncher/
+    install -Dm644 Binaries/*.txt -t $out/share/doc/y-cruncher/
+    install -Dm644 Custom\ Formulas/#README.txt -t $out/share/doc/y-cruncher/
 
     runHook postInstall
   '';
```
