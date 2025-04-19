From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dleyna-renderer: drop
Date: Sat, 19 Apr 2025 19:30:32 +0000
Message-ID: <400157.patch.56c54a5d8750@nixpkgs.nixlore.dev>
In-Reply-To: <400157@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157/commits/56c54a5d8750451a4a00f2d13f4c7a9284e7da67
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dleyna-renderer/package.nix | 76 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/dl/dleyna-renderer/package.nix

diff --git a/pkgs/by-name/dl/dleyna-renderer/package.nix b/pkgs/by-name/dl/dleyna-renderer/package.nix
deleted file mode 100644
index d4d0adb60244..000000000000
--- a/pkgs/by-name/dl/dleyna-renderer/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  meson,
-  ninja,
-  pkg-config,
-  dleyna-connector-dbus,
-  dleyna-core,
-  gssdp,
-  gupnp,
-  gupnp-av,
-  gupnp-dlna,
-  libsoup_2_4,
-  makeWrapper,
-  docbook-xsl-nons,
-  libxslt,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dleyna-renderer";
-  version = "0.7.2";
-
-  src = fetchFromGitHub {
-    owner = "phako";
-    repo = "dleyna-renderer";
-    rev = "v${version}";
-    sha256 = "sha256-bGasT3XCa7QHV3D7z59TSHoqWksNSIgaO0z9zYfHHuw=";
-  };
-
-  patches = [
-    # Fix build with meson 1.2. We use the gentoo patch instead of the
-    # usptream one because the latter only applies on the libsoup_3 based
-    # merged dLeyna project.
-    # https://gitlab.gnome.org/World/dLeyna/-/merge_requests/6
-    (fetchpatch {
-      url = "https://github.com/gentoo/gentoo/raw/2ebe20ff4cda180cc248d31a021107d08ecf39d9/net-libs/dleyna-renderer/files/meson-1.2.0.patch";
-      sha256 = "sha256-/p2OaPO5ghWtPotwIir2TtcFF5IDFN9FFuyqPHevuFI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    makeWrapper
-
-    # manpage
-    docbook-xsl-nons
-    libxslt # for xsltproc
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
-    wrapProgram "$out/libexec/dleyna-renderer-service" \
-      --set DLEYNA_CONNECTOR_PATH "$DLEYNA_CONNECTOR_PATH"
-  '';
-
-  meta = with lib; {
-    description = "Library to discover and manipulate Digital Media Renderers";
-    homepage = "https://github.com/phako/dleyna-renderer";
-    maintainers = with maintainers; [ jtojnar ];
-    platforms = platforms.unix;
-    license = licenses.lgpl21Only;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 014ea85d99b7..81ff363d4dcd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -502,6 +502,7 @@ mapAliases {
   diskonaut = throw "'diskonaut' was removed due to lack of upstream maintenance"; # Added 2025-01-25
   dleyna-core = dleyna; # Added 2025-04-19
   dleyna-connector-dbus = dleyna; # Added 2025-04-19
+  dleyna-renderer = dleyna; # Added 2025-04-19
   dnnl = throw "'dnnl' has been renamed to/replaced by 'oneDNN'"; # Converted to throw 2024-10-17
   dnscrypt-wrapper = throw "dnscrypt-wrapper was removed because it has been effectively unmaintained since 2018. Use DNSCcrypt support in dnsdist instead"; # Added 2024-09-14
   docear = throw "Docear was removed because it was unmaintained upstream. JabRef, Zotero, or Mendeley are potential replacements."; # Added 2024-11-02
