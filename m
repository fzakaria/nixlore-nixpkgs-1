From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thiefmd: drop
Date: Thu, 20 Feb 2025 09:50:57 +0000
Message-ID: <383609.patch.6ce735ffb806@nixpkgs.nixlore.dev>
In-Reply-To: <383609@nixpkgs.nixlore.dev>
References: <383609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383609/commits/6ce735ffb806ee0df8ab9221a0b919a6fc28a3d0
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thiefmd/package.nix | 72 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/th/thiefmd/package.nix

diff --git a/pkgs/by-name/th/thiefmd/package.nix b/pkgs/by-name/th/thiefmd/package.nix
deleted file mode 100644
index 45ecb8651d6d..000000000000
--- a/pkgs/by-name/th/thiefmd/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  vala,
-  pkg-config,
-  wrapGAppsHook3,
-  desktop-file-utils,
-  discount,
-  glib,
-  gtk3,
-  gtksourceview4,
-  gtkspell3,
-  json-glib,
-  libarchive,
-  libgee,
-  libhandy,
-  libsecret,
-  libxml2,
-  link-grammar,
-  webkitgtk_4_1,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "thiefmd";
-  version = "0.2.7";
-
-  src = fetchFromGitHub {
-    owner = "kmwallio";
-    repo = "ThiefMD";
-    rev = "v${version}";
-    hash = "sha256-noNfGFMeIyKhAgiovJDn91TLELAOQ4nD/5QlQfsKTII=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    pkg-config
-    wrapGAppsHook3
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    discount # libmarkdown
-    glib
-    gtk3
-    gtksourceview4
-    gtkspell3
-    json-glib
-    libarchive
-    libgee
-    libhandy
-    libsecret
-    libxml2
-    link-grammar
-    webkitgtk_4_1
-  ];
-
-  meta = with lib; {
-    description = "Markdown & Fountain editor that helps with organization and management";
-    homepage = "https://thiefmd.com";
-    downloadPage = "https://github.com/kmwallio/ThiefMD";
-    mainProgram = "com.github.kmwallio.thiefmd";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ aleksana ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f24eadb8713..83f0431fc774 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1398,6 +1398,7 @@ mapAliases {
   termplay = throw "'termplay' has been removed due to lack of maintenance upstream"; # Added 2025-01-25
   testVersion = testers.testVersion; # Added 2022-04-20
   tfplugindocs = terraform-plugin-docs; # Added 2023-11-01
+  thiefmd = throw "'thiefmd' has been removed due to lack of maintenance upstream and incompatible with newer Pandoc. Please use 'apostrophe' or 'folio' instead"; # Added 2025-02-20
   invalidateFetcherByDrvHash = testers.invalidateFetcherByDrvHash; # Added 2022-05-05
   tijolo = throw "'tijolo' has been removed due to being unmaintained"; # Added 2024-12-27
   timescale-prometheus = throw "'timescale-prometheus' has been renamed to/replaced by 'promscale'"; # Converted to throw 2024-10-17
