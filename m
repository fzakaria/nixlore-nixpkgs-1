From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dleyna-connector-dbus: drop
Date: Sat, 19 Apr 2025 19:30:31 +0000
Message-ID: <400157.patch.6c5307e31b58@nixpkgs.nixlore.dev>
In-Reply-To: <400157@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157/commits/6c5307e31b58f0a2e985b550720c7a3c262ca16d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dl/dleyna-connector-dbus/package.nix      | 53 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/dl/dleyna-connector-dbus/package.nix

diff --git a/pkgs/by-name/dl/dleyna-connector-dbus/package.nix b/pkgs/by-name/dl/dleyna-connector-dbus/package.nix
deleted file mode 100644
index f0b64e2f6361..000000000000
--- a/pkgs/by-name/dl/dleyna-connector-dbus/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  meson,
-  ninja,
-  pkg-config,
-  fetchFromGitHub,
-  fetchpatch,
-  dleyna-core,
-  glib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dleyna-connector-dbus";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "phako";
-    repo = "dleyna-connector-dbus";
-    rev = "v${version}";
-    sha256 = "WDmymia9MD3BRU6BOCzCIMrz9V0ACRzmEGqjbbuUmlA=";
-  };
-
-  patches = [
-    # Fix build with meson 1.2. We use the gentoo patch instead of the
-    # usptream one because the latter only applies on the libsoup_3 based
-    # merged dLeyna project.
-    # https://gitlab.gnome.org/World/dLeyna/-/merge_requests/6
-    (fetchpatch {
-      url = "https://github.com/gentoo/gentoo/raw/4a0982b49a1d94aa785b05d9b7d256c26c499910/net-libs/dleyna-connector-dbus/files/meson-1.2.0.patch";
-      sha256 = "sha256-/p2OaPO5ghWtPotwIir2TtcFF5IDFN9FFuyqPHevuFI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    dleyna-core
-    glib
-  ];
-
-  meta = with lib; {
-    description = "D-Bus API for the dLeyna services";
-    homepage = "https://github.com/phako/dleyna-connector-dbus";
-    maintainers = with maintainers; [ jtojnar ];
-    platforms = platforms.unix;
-    license = licenses.lgpl21Only;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d7ce048a9e9c..014ea85d99b7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -501,6 +501,7 @@ mapAliases {
   dillong = throw "'dillong' has been removed, as upstream is abandoned since 2021-12-13. Use either 'dillo' or 'dillo-plus'. The latter integrates features from dillong."; # Added 2024-10-07
   diskonaut = throw "'diskonaut' was removed due to lack of upstream maintenance"; # Added 2025-01-25
   dleyna-core = dleyna; # Added 2025-04-19
+  dleyna-connector-dbus = dleyna; # Added 2025-04-19
   dnnl = throw "'dnnl' has been renamed to/replaced by 'oneDNN'"; # Converted to throw 2024-10-17
   dnscrypt-wrapper = throw "dnscrypt-wrapper was removed because it has been effectively unmaintained since 2018. Use DNSCcrypt support in dnsdist instead"; # Added 2024-09-14
   docear = throw "Docear was removed because it was unmaintained upstream. JabRef, Zotero, or Mendeley are potential replacements."; # Added 2024-11-02
