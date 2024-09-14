From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] mhwaveedit: remove
Date: Sat, 14 Sep 2024 13:47:45 +0000
Message-ID: <341837.patch.4b37f165fda9@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/4b37f165fda99debcb8230cf06164de28b09049b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/mhwaveedit/default.nix | 40 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/audio/mhwaveedit/default.nix

diff --git a/pkgs/applications/audio/mhwaveedit/default.nix b/pkgs/applications/audio/mhwaveedit/default.nix
deleted file mode 100644
index 5714de0ee7b4..000000000000
--- a/pkgs/applications/audio/mhwaveedit/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, SDL, alsa-lib, autoreconfHook, gtk2, libjack2, ladspaH
-, ladspaPlugins, libsamplerate, libsndfile, pkg-config, libpulseaudio, lame
-, vorbis-tools }:
-
-stdenv.mkDerivation rec {
-  pname = "mhwaveedit";
-  version = "1.4.24";
-
-  src = fetchFromGitHub {
-    owner = "magnush";
-    repo = "mhwaveedit";
-    rev = "v${version}";
-    sha256 = "037pbq23kh8hsih994x2sv483imglwcrqrx6m8visq9c46fi0j1y";
-  };
-
-  nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config ];
-
-  preAutoreconf = "(cd docgen && sh gendocs.sh)";
-
-  buildInputs = [
-    SDL alsa-lib gtk2 libjack2 ladspaH libsamplerate libsndfile libpulseaudio
-  ];
-
-  configureFlags = [ "--with-default-ladspa-path=${ladspaPlugins}/lib/ladspa" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/mhwaveedit \
-      --prefix PATH : ${lame}/bin/ \
-      --prefix PATH : ${vorbis-tools}/bin/
-  '';
-
-  meta = with lib; {
-    description = "Graphical program for editing, playing and recording sound files";
-    mainProgram = "mhwaveedit";
-    homepage = "https://github.com/magnush/mhwaveedit";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4dba8d534b76..57da02c21e62 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -984,6 +984,7 @@ mapAliases ({
   mdt = md-tui; # Added 2024-09-03
   meme = meme-image-generator; # Added 2021-04-21
   mess = throw "'mess' has been renamed to/replaced by 'mame'"; # Converted to throw 2023-09-10
+  mhwaveedit = throw "'mkwaveedit' has been removed due to lack of maintenance upstream. Consider using 'audacity' or 'tenacity' instead";
   microcodeAmd = microcode-amd; # Added 2024-09-08
   microcodeIntel = microcode-intel; # Added 2024-09-08
   microsoft_gsl = microsoft-gsl; # Added 2023-05-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32e83cb21e68..897b92d3b779 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31595,10 +31595,6 @@ with pkgs;
 
   metersLv2 = callPackage ../applications/audio/meters_lv2 { };
 
-  mhwaveedit = callPackage ../applications/audio/mhwaveedit {
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
-
   michabo = libsForQt5.callPackage ../applications/misc/michabo { };
 
   mid2key = callPackage ../applications/audio/mid2key { };
