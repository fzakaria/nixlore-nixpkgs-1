From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] balatro: init at 1.0.1n
Date: Sat, 31 Aug 2024 12:53:36 +0000
Message-ID: <338610.patch.24c766e018f1@nixpkgs.nixlore.dev>
In-Reply-To: <338610@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610/commits/24c766e018f1ae89ff264491b94101caa9bb5450
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balatro/globals.patch | 15 +++++
 pkgs/by-name/ba/balatro/package.nix   | 79 +++++++++++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/ba/balatro/globals.patch
 create mode 100644 pkgs/by-name/ba/balatro/package.nix

diff --git a/pkgs/by-name/ba/balatro/globals.patch b/pkgs/by-name/ba/balatro/globals.patch
new file mode 100644
index 000000000000..b896a1deb61a
--- /dev/null
+++ b/pkgs/by-name/ba/balatro/globals.patch
@@ -0,0 +1,15 @@
+--- result/share/balatro/globals.lua    1970-01-01 01:00:01.000000000 +0100
++++ result/share/balatro/globals.lua    1970-01-01 01:00:01.000000000 +0100
+@@ -56,6 +56,12 @@ function Game:set_globals()
+         self.F_CRASH_REPORTS = false
+     end
+ 
++    if love.system.getOS() == 'Linux' then
++        self.F_SAVE_TIMER = 5
++        self.F_DISCORD = true
++        self.F_ENGLISH_ONLY = false
++    end
++
+     if love.system.getOS() == 'Nintendo Switch' then
+         self.F_HIDE_BETA_LANGS = true
+         self.F_BASIC_CREDITS = true
diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
new file mode 100644
index 000000000000..181cd305411b
--- /dev/null
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  love,
+  lovely-injector,
+  p7zip,
+  copyDesktopItems,
+  makeWrapper,
+  makeDesktopItem,
+  requireFile,
+  withMods ? true,
+  withLinuxPatch ? true,
+}:
+let
+  version = "1.0.1n";
+  balatroExe = requireFile {
+    name = "Balatro-${version}.exe";
+    url = "https://store.steampowered.com/app/2379780/Balatro/";
+    # Use `nix hash file --sri --type sha256` to get the correct hash
+    hash = "sha256-mJ5pL+Qj3+ldOLFcQc64dM0edTeQSePIYpp5EuwxKXo=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "balatro";
+  inherit version;
+  nativeBuildInputs = [
+    p7zip
+    copyDesktopItems
+    makeWrapper
+  ];
+  buildInputs = [ love ] ++ lib.optional withMods lovely-injector;
+  dontUnpack = true;
+  desktopItems = [
+    (makeDesktopItem {
+      name = "balatro";
+      desktopName = "Balatro";
+      exec = "balatro";
+      keywords = [ "Game" ];
+      categories = [ "Game" ];
+      icon = "balatro";
+    })
+  ];
+  buildPhase = ''
+    runHook preBuild
+    tmpdir=$(mktemp -d)
+    7z x ${balatroExe} -o$tmpdir -y
+    ${if withLinuxPatch then "patch $tmpdir/globals.lua -i ${./globals.patch}" else ""}
+    patchedExe=$(mktemp -u).zip
+    7z a $patchedExe $tmpdir/*
+    runHook postBuild
+  '';
+
+  # The `cat` bit is a hack suggested by whitelje (https://github.com/ethangreen-dev/lovely-injector/pull/66#issuecomment-2319615509)
+  # to make it so that lovely will pick up Balatro as the game name. The `LD_PRELOAD` bit is used to load lovely and it is the
+  # 'official' way of doing it.
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 $tmpdir/resources/textures/2x/balatro.png -t $out/share/icons/
+
+    cat ${lib.getExe love} $patchedExe > $out/share/Balatro
+    chmod +x $out/share/Balatro
+
+    makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods "--prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so'"}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Poker roguelike";
+    longDescription = ''
+      Balatro is a hypnotically satisfying deckbuilder where you play illegal poker hands,
+      discover game-changing jokers, and trigger adrenaline-pumping, outrageous combos.
+    '';
+    license = lib.licenses.unfree;
+    homepage = "https://store.steampowered.com/app/2379780/Balatro/";
+    maintainers = [ lib.maintainers.antipatico ];
+    platforms = love.meta.platforms;
+    mainProgram = "balatro";
+  };
+}
