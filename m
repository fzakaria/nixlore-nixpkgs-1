From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonring: init at 0.0.950
Date: Sun, 06 Jul 2025 02:47:26 +0000
Message-ID: <422840.patch.b30e1041cd20@nixpkgs.nixlore.dev>
In-Reply-To: <422840@nixpkgs.nixlore.dev>
References: <422840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422840/commits/b30e1041cd20992f9054a5429fe86fd3d280b0ea
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonring/package.nix | 95 ++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/mo/moonring/package.nix

diff --git a/pkgs/by-name/mo/moonring/package.nix b/pkgs/by-name/mo/moonring/package.nix
new file mode 100644
index 000000000000..3bcf59cf2c1a
--- /dev/null
+++ b/pkgs/by-name/mo/moonring/package.nix
@@ -0,0 +1,95 @@
+{
+  copyDesktopItems,
+  icoutils,
+  imagemagick,
+  lib,
+  love,
+  makeDesktopItem,
+  makeWrapper,
+  p7zip,
+  requireFile,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "moonring";
+  version = "0.0.950";
+
+  src = requireFile {
+    name = "moonring-win.zip"; # Windows build is easiest to extract
+    url = "https://dene.itch.io/moonring#download";
+    # Use `nix --extra-experimental-features nix-command hash file --sri --type sha256` to get the correct hash
+    hash = "sha256-DHTgl5wTv0yM416AzUNOsz0iTcRrcSKUg1lPoojQXLA=";
+  };
+
+  nativeBuildInputs = [
+    p7zip
+    copyDesktopItems
+    icoutils
+    imagemagick
+    makeWrapper
+  ];
+  buildInputs = [ love ];
+
+  dontUnpack = true;
+  buildPhase = ''
+    runHook preBuild
+
+    # Unzip the file a user would download
+    tmpdir=$(mktemp -d)
+    7z x ${finalAttrs.src} -o$tmpdir -y
+
+    # Unzip the executable contained within
+    tmpdir2=$(mktemp -d)
+    7z x $tmpdir/Moonring.exe -o$tmpdir2 -y
+
+    # Reassemble
+    patchedExe=$(mktemp -u).zip
+    7z a $patchedExe $tmpdir2/*
+
+    # Extract icon
+    tmpdir3=$(mktemp -d)
+    wrestool -x -t 14 $tmpdir/Moonring.exe > $tmpdir3/moonring.ico
+    magick $tmpdir3/moonring.ico $tmpdir3/moonring.png
+
+    runHook postBuild
+  '';
+
+  # The `cat` bit is a hack suggested by whitelje (https://github.com/ethangreen-dev/lovely-injector/pull/66#issuecomment-2319615509)
+  # to make it so that love will pick up Moonring as the game name.
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 $tmpdir3/moonring-6.png -t $out/share/icons
+
+    cat ${lib.getExe love} $patchedExe > $out/share/Moonring
+    chmod +x $out/share/Moonring
+
+    makeWrapper $out/share/Moonring $out/bin/moonring
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "moonring";
+      desktopName = "Moonring";
+      exec = "moonring";
+      keywords = [ "Game" ];
+      categories = [ "Game" ];
+      icon = "moonring";
+    })
+  ];
+
+  meta = {
+    description = "Retro, Ultima-inspired RPG";
+    longDescription = ''
+      Moonring is a retro-inspired open-world, turn-based, tile RPG in the
+      style of the old Ultima games, but created with modern design
+      sensibilities, and a unique neon aesthetic.
+    '';
+    license = lib.licenses.unfree;
+    homepage = "https://store.steampowered.com/app/2373630/Moonring/";
+    maintainers = [ lib.maintainers.jonhermansen ];
+    platforms = love.meta.platforms;
+    mainProgram = "moonring";
+  };
+})
