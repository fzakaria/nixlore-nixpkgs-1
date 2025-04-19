From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dleyna-server: drop
Date: Sat, 19 Apr 2025 19:30:33 +0000
Message-ID: <400157.patch.bbba0650329e@nixpkgs.nixlore.dev>
In-Reply-To: <400157@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157/commits/bbba0650329effba9d0f342b0e7daf1fd04c3763
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dleyna-server/package.nix | 70 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/dl/dleyna-server/package.nix

diff --git a/pkgs/by-name/dl/dleyna-server/package.nix b/pkgs/by-name/dl/dleyna-server/package.nix
deleted file mode 100644
index 6850d3d8200c..000000000000
--- a/pkgs/by-name/dl/dleyna-server/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  meson,
-  ninja,
-  makeWrapper,
-  pkg-config,
-  dleyna-core,
-  dleyna-connector-dbus,
-  gssdp,
-  gupnp,
-  gupnp-av,
-  gupnp-dlna,
-  libsoup_2_4,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dleyna-server";
-  version = "0.7.2";
-
-  src = fetchFromGitHub {
-    owner = "phako";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-jlF9Lr/NG+Fsy/bB7aLb7xOLqel8GueJK5luo9rsDME=";
-  };
-
-  patches = [
-    # Fix build with meson 1.2. We use the gentoo patch instead of the
-    # usptream one because the latter only applies on the libsoup_3 based
-    # merged dLeyna project.
-    # https://gitlab.gnome.org/World/dLeyna/-/merge_requests/6
-    (fetchpatch {
-      url = "https://github.com/gentoo/gentoo/raw/2e3a1f4f7a1ef0c3e387389142785d98b5834e60/net-misc/dleyna-server/files/meson-1.2.0.patch";
-      sha256 = "sha256-/p2OaPO5ghWtPotwIir2TtcFF5IDFN9FFuyqPHevuFI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    dleyna-core
-    dleyna-connector-dbus # runtime dependency to be picked up to DLEYNA_CONNECTOR_PATH
-    gssdp
-    gupnp
-    gupnp-av
-    gupnp-dlna
-    libsoup_2_4
-  ];
-
-  preFixup = ''
-    wrapProgram "$out/libexec/dleyna-server-service" \
-      --set DLEYNA_CONNECTOR_PATH "$DLEYNA_CONNECTOR_PATH"
-  '';
-
-  meta = with lib; {
-    description = "Library to discover, browse and manipulate Digital Media Servers";
-    homepage = "https://github.com/phako/dleyna-server";
-    maintainers = with maintainers; [ jtojnar ];
-    platforms = platforms.unix;
-    license = licenses.lgpl21Only;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 81ff363d4dcd..4d1a44078c9d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -503,6 +503,7 @@ mapAliases {
   dleyna-core = dleyna; # Added 2025-04-19
   dleyna-connector-dbus = dleyna; # Added 2025-04-19
   dleyna-renderer = dleyna; # Added 2025-04-19
+  dleyna-server = dleyna; # Added 2025-04-19
   dnnl = throw "'dnnl' has been renamed to/replaced by 'oneDNN'"; # Converted to throw 2024-10-17
   dnscrypt-wrapper = throw "dnscrypt-wrapper was removed because it has been effectively unmaintained since 2018. Use DNSCcrypt support in dnsdist instead"; # Added 2024-09-14
   docear = throw "Docear was removed because it was unmaintained upstream. JabRef, Zotero, or Mendeley are potential replacements."; # Added 2024-11-02
