From: "Matthieu Baechler" <matthieu@baechler-craftsmanship.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cups-browsed: init at 2.0.1 + CVE-2024-47176 fix
Date: Fri, 30 Aug 2024 10:20:24 +0000
Message-ID: <338374.patch.e518994052ab@nixpkgs.nixlore.dev>
In-Reply-To: <338374@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374/commits/e518994052ab2a2a0e495e7a718061429efbbad2
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-browsed/package.nix | 68 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/cu/cups-browsed/package.nix

diff --git a/pkgs/by-name/cu/cups-browsed/package.nix b/pkgs/by-name/cu/cups-browsed/package.nix
new file mode 100644
index 000000000000..c8f83fe5c3c6
--- /dev/null
+++ b/pkgs/by-name/cu/cups-browsed/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  cups,
+  libcupsfilters,
+  libppd,
+  glib,
+  libresolv,
+  withAvahi ? true,
+  avahi,
+  withLDAP ? true,
+  openldap,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cups-browsed";
+  version = "2.0.1-1";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "cups-browsed";
+    rev = "1d1072a0de573b7850958df614e9ec5b73ea0e0d";
+    hash = "sha256-jT8sBKKU/dVAWecDdU5BqdaUZcd0vKvg9gJ9bQ6FBIg=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      cups
+      glib
+      libppd
+      libcupsfilters
+    ]
+    ++ lib.optionals withAvahi [ avahi ]
+    ++ lib.optionals withLDAP [ openldap ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libresolv ];
+
+  # From weechat:
+  # Fix '_res_9_init: undefined symbol' error
+  CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT=1 -lresolv";
+
+  configureFlags = [
+    "--with-rcdir=no"
+    (lib.enableFeature withAvahi "avahi")
+    (lib.enableFeature withLDAP "ldap")
+  ];
+
+  makeFlags = [
+    "CUPS_SERVERBIN=${placeholder "out"}/lib/cups"
+    "CUPS_DATADIR=${placeholder "out"}/share/cups"
+    "CUPS_SERVERROOT=${placeholder "out"}/etc/cups"
+  ];
+
+  meta = with lib; {
+    description = "Helper daemon to browse the network for remote CUPS queues and IPP network printers";
+    homepage = "https://github.com/OpenPrinting/cups-browsed";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12aace53e661..0a0ca1d35229 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28853,6 +28853,10 @@ with pkgs;
 
   cuneiform = callPackage ../tools/graphics/cuneiform { };
 
+  cups-browsed = callPackage ../by-name/cu/cups-browsed/package.nix {
+    inherit (darwin) libresolv;
+  };
+
   curseradio = callPackage ../applications/audio/curseradio { };
 
   curtail = callPackage ../applications/graphics/curtail { };
