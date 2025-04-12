From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vocal: drop
Date: Sat, 12 Apr 2025 13:43:53 +0000
Message-ID: <398146.patch.42d9b304b72b@nixpkgs.nixlore.dev>
In-Reply-To: <398146@nixpkgs.nixlore.dev>
References: <398146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398146/commits/42d9b304b72b254f9d82f1b1d76b4af79eecc968
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Archived repos:
https://github.com/VocalPodcastProject/vocal
https://codeberg.org/nathandyer/Vocal

Statement by the original upstream developer:
https://nathandyer.me/2024/11/26/end-of-vocal.html

The project had a flathub release planned,
but never reached the 4.0.0 milestone listed as first actual release.
---
 doc/release-notes/rl-2505.section.md |  2 +
 pkgs/by-name/vo/vocal/package.nix    | 98 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 3 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/by-name/vo/vocal/package.nix

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 8294606c917f..213b0c0b346a 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -59,6 +59,8 @@
 
 - The `ephemeral` package was removed due to upstream archival in early 2022.
 
+- The `vocal` package was removed due to upstream archival. The upstream developer suggests using `gnome-podcasts` or `kasts` instead.
+
 - [testers.shellcheck](https://nixos.org/manual/nixpkgs/unstable/#tester-shellcheck) now warns when `name` is not provided.
   The `name` argument will become mandatory in a future release.
 
diff --git a/pkgs/by-name/vo/vocal/package.nix b/pkgs/by-name/vo/vocal/package.nix
deleted file mode 100644
index dd43e0263909..000000000000
--- a/pkgs/by-name/vo/vocal/package.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  nix-update-script,
-  cmake,
-  ninja,
-  vala,
-  pkg-config,
-  pantheon,
-  gtk3,
-  glib,
-  glib-networking,
-  libxml2,
-  webkitgtk_4_0,
-  clutter-gtk,
-  clutter-gst,
-  libunity,
-  libnotify,
-  sqlite,
-  gst_all_1,
-  json-glib,
-  libgee,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vocal";
-  version = "2.4.2";
-
-  src = fetchFromGitHub {
-    owner = "needle-and-thread";
-    repo = pname;
-    rev = version;
-    sha256 = "1c4n89rdl9r13kmmh2qymmy9sa6shjwai7df48k2kfn0pnzq5mad";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    libxml2
-    ninja
-    vala
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = with gst_all_1; [
-    clutter-gst
-    clutter-gtk
-    glib
-    gst-plugins-base
-    gst-plugins-good
-    gstreamer
-    gtk3
-    json-glib
-    libgee
-    libnotify
-    libunity
-    pantheon.granite
-    sqlite
-    webkitgtk_4_0
-    glib-networking
-  ];
-
-  patches = [
-    # granite 6.0.0 removed about dialogs
-    # see: https://github.com/needle-and-thread/vocal/issues/483
-    (fetchpatch {
-      name = "remove-about.patch";
-      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/03543ffdb6cd52ce1a8293f3303225b3afac2431/trunk/remove-about.patch";
-      sha256 = "sha256-yGD7BYOTmqs4h+Odh/mB3fI1HM7GDO6F+QaHpRUD5p4=";
-    })
-  ];
-
-  postPatch = ''
-    # Fix build with vala 0.56
-    # https://github.com/needle-and-thread/vocal/pull/503
-    substituteInPlace src/Vocal.vala \
-      --replace "public const OptionEntry[] app_options" "private const OptionEntry[] app_options"
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Podcast client for the modern free desktop";
-    longDescription = ''
-      Vocal is a powerful, fast, and intuitive application that helps users find new podcasts, manage their libraries, and enjoy the best that independent audio and video publishing has to offer. Vocal features full support for both episode downloading and streaming, native system integration, iTunes store search and top 100 charts (with international results support), iTunes link parsing, OPML importing and exporting, and so much more. Plus, it has great smart features like automatically keeping your library clean from old files, and the ability to set custom skip intervals.
-    '';
-    homepage = "https://github.com/needle-and-thread/vocal";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ] ++ teams.pantheon.members;
-    platforms = platforms.linux;
-    mainProgram = "com.github.needleandthread.vocal";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 80fa352d79b5..d378fcb1f26e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1804,6 +1804,7 @@ mapAliases {
   vistafonts-cht = vista-fonts-cht; # Added 2025-02-03
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
+  vocal = throw "'vocal' has been archived upstream. Consider using 'gnome-podcasts' or 'kasts' instead."; # Added 2025-04-12
   void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   vuze = throw "'vuze' was removed because it is unmaintained upstream and insecure (CVE-2018-13417). BiglyBT is a maintained fork."; # Added 2024-11-22
