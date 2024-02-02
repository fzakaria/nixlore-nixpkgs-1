From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vegastrike: init at 0.8.0
Date: Fri, 02 Feb 2024 13:39:22 +0000
Message-ID: <285802.patch.b055dbb09887@nixpkgs.nixlore.dev>
In-Reply-To: <285802@nixpkgs.nixlore.dev>
References: <285802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285802/commits/b055dbb0988753fe1fde1f318ee183adc0533f4e
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ve/vegastrike-utcs-data/package.nix       | 34 +++++++
 pkgs/by-name/ve/vegastrike/package.nix        | 96 +++++++++++++++++++
 2 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/ve/vegastrike-utcs-data/package.nix
 create mode 100644 pkgs/by-name/ve/vegastrike/package.nix

diff --git a/pkgs/by-name/ve/vegastrike-utcs-data/package.nix b/pkgs/by-name/ve/vegastrike-utcs-data/package.nix
new file mode 100644
index 000000000000..f33f8bd9abe3
--- /dev/null
+++ b/pkgs/by-name/ve/vegastrike-utcs-data/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, vegastrike
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vegastrike-utcs-data";
+  inherit (vegastrike) version;
+
+  src = fetchFromGitHub {
+    owner = "vegastrike";
+    repo = "Assets-Production";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XGDg3s8VAtJsO2HnbjA3Yt42euBFH79hIFfSh81jafk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r $src $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Vega Strike - Upon The Coldest Sea - Assets";
+    homepage = "https://www.vega-strike.org";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    platforms = platforms.linux;
+    hydraPlatforms = [ ];
+  };
+})
diff --git a/pkgs/by-name/ve/vegastrike/package.nix b/pkgs/by-name/ve/vegastrike/package.nix
new file mode 100644
index 000000000000..d2bfaa78df76
--- /dev/null
+++ b/pkgs/by-name/ve/vegastrike/package.nix
@@ -0,0 +1,96 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, makeWrapper
+# python311 causes trouble
+# https://github.com/vegastrike/Vega-Strike-Engine-Source/issues/777
+# Will be fixed in next release. There is alternatively a patch that fixes this
+# and allows to switch to latest python if needed
+, python310
+, libpng
+, libjpeg
+, expat
+, gtk3
+, glib
+, openal
+, libogg
+, libvorbis
+, SDL
+, boost
+, python310Packages
+, freeglut
+, vegastrike-utcs-data
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vegastrike";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "vegastrike";
+    repo = "Vega-Strike-Engine-Source";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8NwXp7PDh8DL777LZcpyC2UmKFwzg1XKIGrL5hzKpbg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+
+  buildInputs = [
+    python310
+    libpng
+    libjpeg
+    expat
+    gtk3
+    glib
+    openal
+    libogg
+    libvorbis
+    SDL
+    boost
+    python310Packages.boost
+    freeglut
+    vegastrike-utcs-data
+  ];
+
+  # the bundled FindGTK3.cmake causes trouble, so we hack around it
+  cmakeFlags = [
+    "-DGTK3_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/engine";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    # expose the unwrapped binaries because the engine can run other games,
+    # not only "Upon The Coldest Sea"
+    cp vegastrike-engine $out/bin
+    cp setup/vegasettings $out/bin
+
+    # upstream says the wrappers for "Upon The Coldest Sea" shall be named vs
+    # and vsettings
+    # https://github.com/vegastrike/Vega-Strike-Engine-Source/?tab=readme-ov-file#executable-name-changes
+    makeWrapper $out/bin/vegastrike-engine $out/bin/vs \
+      --add-flags '-d${vegastrike-utcs-data}'
+    makeWrapper $out/bin/vegasettings $out/bin/vsettings \
+      --add-flags '--target ${vegastrike-utcs-data}'
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A Space Flight Simulator that allows a player to explore, trade, and fight in the vast open space";
+    longDescription = ''
+      Vega Strike is a Space Flight Simulator that allows a player to explore, trade, and fight in the vast open space. You start in an old beat up cargo ship, with endless possibilities in front of you and just enough cash to scrape together a life. Yet danger lurks in the space beyond.
+    '';
+    homepage = "https://www.vega-strike.org";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    platforms = platforms.linux;
+  };
+})
