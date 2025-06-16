From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack_rack: drop
Date: Mon, 16 Jun 2025 08:18:51 +0000
Message-ID: <417166.patch.60358fe82768@nixpkgs.nixlore.dev>
In-Reply-To: <417166@nixpkgs.nixlore.dev>
References: <417166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417166/commits/60358fe827685020ecbcade817b79d0f2e3b16fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused, unmaintained upstream, and has not built [since 2025-01-15](https://hydra.nixos.org/build/282788842).

(cherry picked from commit 2f79f084a1360acc22a93dba4ec0dce01cd9ebbf)
---
 pkgs/by-name/ja/jack_rack/package.nix | 44 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ja/jack_rack/package.nix

diff --git a/pkgs/by-name/ja/jack_rack/package.nix b/pkgs/by-name/ja/jack_rack/package.nix
deleted file mode 100644
index a8703792a8af..000000000000
--- a/pkgs/by-name/ja/jack_rack/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libjack2,
-  ladspaH,
-  gtk2,
-  alsa-lib,
-  libxml2,
-  lrdf,
-}:
-stdenv.mkDerivation rec {
-  pname = "jack-rack";
-  version = "1.4.7";
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
-    sha256 = "1lmibx9gicagcpcisacj6qhq6i08lkl5x8szysjqvbgpxl9qg045";
-  };
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libjack2
-    ladspaH
-    gtk2
-    alsa-lib
-    libxml2
-    lrdf
-  ];
-  NIX_LDFLAGS = "-lm -lpthread";
-
-  meta = {
-    description = ''An effects "rack" for the JACK low latency audio API'';
-    longDescription = ''
-      JACK Rack is an effects "rack" for the JACK low latency audio
-      API. The rack can be filled with LADSPA effects plugins and can
-      be controlled using the ALSA sequencer. It's phat; it turns your
-      computer into an effects box.
-    '';
-    homepage = "https://jack-rack.sourceforge.net/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.astsmtl ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dcb3bba065f4..72c64d498b05 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -909,6 +909,7 @@ mapAliases {
   ### J ###
 
   jack2Full = throw "'jack2Full' has been renamed to/replaced by 'jack2'"; # Converted to throw 2024-10-17
+  jack_rack = throw "'jack_rack' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   jami-client-qt = jami-client; # Added 2022-11-06
   jami-client = jami; # Added 2023-02-10
   jami-daemon = jami.daemon; # Added 2023-02-10
