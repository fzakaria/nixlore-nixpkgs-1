From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 2.2.1 -> 3.0.2
Date: Thu, 05 Sep 2024 18:08:55 +0000
Message-ID: <299298.c2332351868@nixpkgs.nixlore.dev>
In-Reply-To: <299298@nixpkgs.nixlore.dev>
References: <299298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299298#issuecomment-2332351868
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll leave here my take on packaging this app. I tried to get rid of overriding `installPhase` to make things a bit cleaner. It also disables application updater (don't know if it was enabled previously). Maybe someone will use it. Unfortunately, screenscraper doesn't work and crashes the app.
```nix
{ lib
, SDL2
, alsa-lib
, cmake
, fetchFromGitLab
, ffmpeg
, freeimage
, freetype
, libgit2
, pkg-config
, poppler
, pugixml
, stdenv
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "es-de";
  version = "3.0.3";

  src = fetchFromGitLab {
    owner = "es-de";
    repo = "emulationstation-de";
    rev = "v${finalAttrs.version}";
    hash = "sha256-RGlXFybbXYx66Hpjp2N3ovK4T5VyS4w0DWRGNvbwugs=";
  };

  outputs = [ "out" "man" ];

  strictDeps = true;

  patches = [
    ./001-add-nixpkgs-retroarch-cores-unix.patch
    ./002-add-nixpkgs-retroarch-cores-linux.patch
  ];

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    alsa-lib
    ffmpeg
    freeimage
    freetype
    libgit2
    poppler
    pugixml
    SDL2
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    
    # By default the application updater will be built
    # which checks for new releases on startup, this disables it.
    "-DAPPLICATION_UPDATER=off"
  ];

  meta = {
    description = "Frontend for browsing and launching games from your multi-platform collection.";
    homepage = "https://es-de.org";
    downloadPage = "https://es-de.org/#Download";
    changelog = "https://gitlab.com/es-de/emulationstation-de/-/blob/v${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ashgoldofficial ivarmedi ];
    mainProgram = "es-de";
    platforms = lib.platforms.linux;
  };
})
```
I didn't change first patch but I added another one. Here it is (002-add-nixpkgs-retroarch-cores-linux.patch).
```patch
--- a/resources/systems/linux/es_find_rules.xml	1970-01-01 05:00:01.000000000 +0500
+++ b/resources/systems/linux/es_find_rules.xml	2024-06-13 19:23:15.428157651 +0500
@@ -41,6 +41,8 @@
             <entry>/usr/lib64/libretro</entry>
             <!-- Manjaro repository -->
             <entry>/usr/lib/libretro</entry>
+            <!-- NixOS / Nixpkgs -->
+            <entry>/run/current-system/sw/lib/retroarch/cores</entry>
         </rule>
     </core>
     <emulator name="3DSEN-WINDOWS">
@@ -1102,4 +1104,4 @@
             <entry>~/bin/ZEsarUX/zesarux</entry>
         </rule>
     </emulator>
-</ruleList>
\ No newline at end of file
+</ruleList>
```
