From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-dl{,-light}: drop
Date: Sat, 21 Dec 2024 12:46:52 +0000
Message-ID: <367092.patch.458d518a1493@nixpkgs.nixlore.dev>
In-Reply-To: <367092@nixpkgs.nixlore.dev>
References: <367092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367092/commits/458d518a1493582ecf3fb4ec770cc50f0149932b
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

youtube-dl is unmaintained sinsce 2021. It's fork yt-dlp had some CVEs
also over the last years, so youtube-dl has some of them too.
---
 pkgs/tools/misc/youtube-dl/default.nix | 116 -------------------------
 pkgs/top-level/aliases.nix             |   2 +
 pkgs/top-level/all-packages.nix        |   4 -
 pkgs/top-level/python-packages.nix     |   6 --
 4 files changed, 2 insertions(+), 126 deletions(-)
 delete mode 100644 pkgs/tools/misc/youtube-dl/default.nix

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
deleted file mode 100644
index 06cef5d1288d..000000000000
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  fetchurl,
-  fetchpatch,
-  buildPythonPackage,
-  zip,
-  ffmpeg,
-  rtmpdump,
-  atomicparsley,
-  pycryptodome,
-  pandoc,
-  # Pandoc is required to build the package's man page. Release tarballs contain a
-  # formatted man page already, though, it will still be installed. We keep the
-  # manpage argument in place in case someone wants to use this derivation to
-  # build a Git version of the tool that doesn't have the formatted man page
-  # included.
-  generateManPage ? false,
-  ffmpegSupport ? true,
-  rtmpSupport ? true,
-  hlsEncryptedSupport ? true,
-  installShellFiles,
-  makeWrapper,
-}:
-
-buildPythonPackage rec {
-
-  pname = "youtube-dl";
-  # The websites youtube-dl deals with are a very moving target. That means that
-  # downloads break constantly. Because of that, updates should always be backported
-  # to the latest stable release.
-  version = "2021.12.17";
-
-  src = fetchurl {
-    url = "https://yt-dl.org/downloads/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-nzuZyLd4RVFltFJfIVBehsf/Vl86wxnhlzPYEBlBNd8=";
-  };
-
-  patches = [
-    # Fixes throttling on youtube.com by decoding a "n-parameter". Without the patch
-    # downloads are capped at about 80KiB/s. See, e.g.,
-    #
-    #   https://github.com/ytdl-org/youtube-dl/issues/29326
-    #
-    # The patch comes from PR https://github.com/ytdl-org/youtube-dl/pull/30184#issuecomment-1025261055
-    # plus follow-up (1e677567) from https://github.com/ytdl-org/youtube-dl/pull/30582
-    (fetchpatch {
-      name = "fix-youtube-dl-speed.patch";
-      url = "https://github.com/ytdl-org/youtube-dl/compare/57044eacebc6f2f3cd83c345e1b6e659a22e4773...1e677567cd083d43f55daef0cc74e5fa24575ae3.diff";
-      sha256 = "11s0j3w60r75xx20p0x2j3yc4d3yvz99r0572si8b5qd93lqs4pr";
-    })
-    # The above patch may fail to decode the n-parameter (if, say, YouTube is updated). Failure to decode
-    # it blocks the download instead of falling back to the throttled version. The patch below implements
-    # better fallback behaviour.
-    (fetchpatch {
-      name = "avoid-crashing-if-nsig-decode-fails.patch";
-      url = "https://github.com/ytdl-org/youtube-dl/commit/41f0043983c831b7c0c3614340d2f66ec153087b.diff";
-      sha256 = "sha256-a72gWhBXCLjuBBD36PpZ5F/AHBdiBv4W8Wf9g4P/aBY=";
-    })
-    # YouTube changed the n-parameter format in April 2022, so decoder updates are required.
-    (fetchpatch {
-      name = "fix-n-descrambling.patch";
-      url = "https://github.com/ytdl-org/youtube-dl/commit/a0068bd6bec16008bda7a39caecccbf84881c603.diff";
-      sha256 = "sha256-tSuEns4jputa2nOOo6JsFXpK3hvJ/+z1/ymcLsd3A6w=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-  buildInputs = [ zip ] ++ lib.optional generateManPage pandoc;
-  propagatedBuildInputs = lib.optional hlsEncryptedSupport pycryptodome;
-
-  # Ensure these utilities are available in $PATH:
-  # - ffmpeg: post-processing & transcoding support
-  # - rtmpdump: download files over RTMP
-  # - atomicparsley: embedding thumbnails
-  makeWrapperArgs =
-    let
-      packagesToBinPath =
-        [ atomicparsley ] ++ lib.optional ffmpegSupport ffmpeg ++ lib.optional rtmpSupport rtmpdump;
-    in
-    [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];
-
-  setupPyBuildFlags = [
-    "build_lazy_extractors"
-  ];
-
-  postInstall = ''
-    installShellCompletion youtube-dl.zsh
-  '';
-
-  # Requires network
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://ytdl-org.github.io/youtube-dl/";
-    description = "Command-line tool to download videos from YouTube.com and other sites";
-    longDescription = ''
-      youtube-dl is a small, Python-based command-line program to download
-      videos from YouTube.com and a few more sites.  youtube-dl is released to
-      the public domain, which means you can modify it, redistribute it or use
-      it however you like.
-    '';
-    license = licenses.publicDomain;
-    maintainers = with maintainers; [
-      bluescreen303
-      fpletz
-    ];
-    platforms = with platforms; linux ++ darwin;
-    mainProgram = "youtube-dl";
-    knownVulnerabilities = [
-      "youtube-dl is unmaintained, migrate to yt-dlp, if possible"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4671edcddff1..aa6ef33e8d49 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1436,6 +1436,8 @@ mapAliases {
   yesplaymusic = throw "YesPlayMusic has been removed as it was broken, unmaintained, and used deprecated Node and Electron versions"; # Added 2024-12-13
   yafaray-core = libyafaray; # Added 2022-09-23
   youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to the 'youtrack' package."; # Added 2024-10-17
+  youtube-dl = throw "`youtube-dl` has been removed as it's unmaintained since 2021, migrate to yt-dlp"; # Added 2024-12-21
+  youtube-dl-light = throw "`youtube-dl-light` has been removed as it's unmaintained since 2021, migrate to yt-dlp"; # Added 2024-12-21
   yrd = throw "'yrd' has been removed, as it was broken and unmaintained"; # added 2024-05-27
 
   ### Z ###
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c184a3976d6..a2f68cd0a9b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16256,10 +16256,6 @@ with pkgs;
 
   your-editor = callPackage ../applications/editors/your-editor { stdenv = gccStdenv; };
 
-  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
-
-  youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
-
   youtube-music = callPackage ../applications/audio/youtube-music {
     pnpm = pnpm_9;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f65417fab994..2a63576b7cbe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18286,12 +18286,6 @@ self: super: with self; {
 
   youtokentome = callPackage ../development/python-modules/youtokentome { };
 
-  youtube-dl = callPackage ../tools/misc/youtube-dl { };
-
-  youtube-dl-light = callPackage ../tools/misc/youtube-dl {
-    ffmpegSupport = false;
-  };
-
   youtubeaio = callPackage ../development/python-modules/youtubeaio { };
 
   yoyo-migrations = callPackage ../development/python-modules/yoyo-migrations { };
