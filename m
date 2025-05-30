From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Fri, 30 May 2025 16:30:48 +0000
Message-ID: <408461.rc2116230711@nixpkgs.nixlore.dev>
In-Reply-To: <408461.rc2115938563@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev> <408461.rc2115938563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#discussion_r2116230711
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    install -Dm644 Binaries/Digits/*.txt -t "$out"/lib/y-cruncher/Binaries/Digits/
> +    install -Dm644 Custom\ Formulas/*.cfg -t "$out"/lib/y-cruncher/Custom\ Formulas/
> +
> +    mkdir -p "$out"/bin/
> +    echo "#!/bin/bash" > "$out"/bin/y-cruncher
> +    echo "exec ${placeholder "out"}/lib/y-cruncher/y-cruncher \$@" >> "$out"/bin/y-cruncher
> +    chmod 755 "$out"/bin/y-cruncher
> +    patchShebangs "$out"/bin/y-cruncher

```patch
diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index 5a42536fb441..c0962ca1dd1f 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -22,10 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 Custom\ Formulas/*.cfg -t "$out"/lib/y-cruncher/Custom\ Formulas/
 
     mkdir -p "$out"/bin/
-    echo "#!/bin/bash" > "$out"/bin/y-cruncher
-    echo "exec ${placeholder "out"}/lib/y-cruncher/y-cruncher \$@" >> "$out"/bin/y-cruncher
-    chmod 755 "$out"/bin/y-cruncher
-    patchShebangs "$out"/bin/y-cruncher
+    ln -s "$out"/lib/y-cruncher/y-cruncher "$out"/bin/y-cruncher
 
     install -Dm644 "Command Lines.txt" -t "$out"/share/doc/y-cruncher/
     install -Dm644 "Read Me.txt" -t "$out"/share/doc/y-cruncher/
```

I looked at the other PR for `y-cruncher` linked here and this works better, but there's probably still room for improvement regarding the handling for the blobs under `Binaries/`
