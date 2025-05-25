From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Sun, 25 May 2025 23:51:35 +0000
Message-ID: <408461.r2866980110@nixpkgs.nixlore.dev>
In-Reply-To: <408461@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#pullrequestreview-2866980110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Worked around the binary issue by having a script that `exec`s the binary located under `$out/lib` this allows for using command line parameters while also keeping `$out/bin` correct. If there's a better way to create the exec script that would be welcome

Also we can use the GitHub release URL instead of their project one for better security, I also added a `nix-update-script` which works. 

Rearranged the parameters as it's standard to have `lib` be the first parameter (not that this changes anything programmatically, just that it looks more consistent.

```patch
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index 2f71db18dbb7..36a1c8920b82 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -1,35 +1,44 @@
 {
-  stdenvNoCC,
   lib,
+  stdenvNoCC,
   fetchurl,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "y-cruncher";
   version = "0.8.6.9545";
 
   src = fetchurl {
-    url = "https://cdn.numberworld.org/y-cruncher-downloads/y-cruncher%20v${finalAttrs.version}-static.tar.xz";
+    url = "https://github.com/Mysticial/y-cruncher/releases/download/v${finalAttrs.version}/y-cruncher.v${finalAttrs.version}-static.tar.xz";
     hash = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 y-cruncher -t $out/bin/
-    find Binaries/ -name "*~*" -printf '"Binaries/%f"\n' | xargs install -Dm755 -t $out/bin/Binaries/
+    install -Dm755 y-cruncher -t "$out"/lib/y-cruncher/
+    find Binaries/ -name "*~*" -printf '"Binaries/%f"\n' | xargs install -Dm755 -t "$out"/lib/y-cruncher/Binaries/
+    install -Dm644 Binaries/Digits/*.txt -t "$out"/lib/y-cruncher/Binaries/Digits/
+    install -Dm644 Custom\ Formulas/*.cfg -t "$out"/lib/y-cruncher/Custom\ Formulas/
 
-    install -Dm644 "Command Lines.txt" -t $out/share/doc/y-cruncher/
-    install -Dm644 "Read Me.txt" -t $out/share/doc/y-cruncher/
-    install -Dm644 "Username.txt" -t $out/share/doc/y-cruncher/
+    mkdir -p "$out"/bin/
+    echo "#!/bin/bash" > "$out"/bin/y-cruncher
+    echo "exec ${placeholder "out"}/lib/y-cruncher/y-cruncher \$@" >> "$out"/bin/y-cruncher
+    chmod 755 "$out"/bin/y-cruncher
+    patchShebangs "$out"/bin/y-cruncher
 
-    install -Dm644 Binaries/*.txt -t $out/share/doc/y-cruncher/
-    install -Dm644 Binaries/Digits/*.txt -t $out/share/doc/y-cruncher/
-    install -Dm644 Custom\ Formulas/*.cfg -t $out/lib/y-cruncher/
-    install -Dm644 Custom\ Formulas/*.txt -t $out/lib/y-cruncher/
+    install -Dm644 "Command Lines.txt" -t "$out"/share/doc/y-cruncher/
+    install -Dm644 "Read Me.txt" -t "$out"/share/doc/y-cruncher/
+    install -Dm644 "Username.txt" -t "$out"/share/doc/y-cruncher/
+    install -Dm644 Binaries/*.txt -t "$out"/share/doc/y-cruncher/
+    install -Dm644 Binaries/Digits/*.txt -t "$out"/share/doc/y-cruncher/
+    install -Dm644 Custom\ Formulas/#README.txt -t "$out"/share/doc/y-cruncher/
 
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Compute Pi and other constants to billions of digits";
     longDescription = ''
```
