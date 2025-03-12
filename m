From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keen4: drop
Date: Wed, 12 Mar 2025 21:15:21 +0000
Message-ID: <389359.patch.ca7828f24260@nixpkgs.nixlore.dev>
In-Reply-To: <389359@nixpkgs.nixlore.dev>
References: <389359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389359/commits/ca7828f242604db801415cdedb4ac19267162693
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source URL is dead, the derivation only builds thanks to cache. It
is also low quality by today standards and had no maintainer for a long
time.
---
 pkgs/by-name/ke/keen4/package.nix | 56 -------------------------------
 1 file changed, 56 deletions(-)
 delete mode 100644 pkgs/by-name/ke/keen4/package.nix

diff --git a/pkgs/by-name/ke/keen4/package.nix b/pkgs/by-name/ke/keen4/package.nix
deleted file mode 100644
index bd425205ee7a..000000000000
--- a/pkgs/by-name/ke/keen4/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dosbox,
-  unzip,
-}:
-
-stdenv.mkDerivation {
-  name = "keen4";
-
-  src = fetchurl {
-    url = "http://tarballs.nixos.org/keen4.zip";
-    sha256 = "12rnc9ksl7v6l8wsxvr26ylkafzq80dbsa7yafzw9pqc8pafkhx1";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    mkdir -p $out/share/keen4
-    mv * $out/share/keen4
-
-    mkdir -p $out/bin
-    cat > $out/bin/keen4 <<EOF
-    #! $SHELL -e
-    if test -z "\$HOME"; then
-        echo "HOME directory not set"
-        exit 1
-    fi
-
-    # Game wants to write in the current directory, but of course we can't
-    # let it write in the Nix store.  So create symlinks to the game files
-    # in ~/.keen4 and execute game from there.
-    mkdir -p \$HOME/.keen4
-    cd \$HOME/.keen4
-
-    ln -sf $out/share/keen4/* .
-
-    ${dosbox}/bin/dosbox ./KEEN4E.EXE -fullscreen -exit || true
-
-    # Cleanup the symlinks.
-    for i in *; do
-        if test -L "\$i"; then
-            rm "\$i"
-        fi
-    done
-    EOF
-    chmod +x $out/bin/keen4
-  '';
-
-  meta = {
-    description = "Commander Keen Episode 4: Secret of the Oracle";
-    license = lib.licenses.unfree;
-    maintainers = [ ];
-  };
-}
