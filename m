From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdns-recursor: move to by-name
Date: Wed, 24 Apr 2024 14:15:53 +0000
Message-ID: <306543.patch.cd928a1eddce@nixpkgs.nixlore.dev>
In-Reply-To: <306543@nixpkgs.nixlore.dev>
References: <306543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306543/commits/cd928a1eddce6f4cfb1ab9383fa72449b977cb4d
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdns-recursor/package.nix  | 65 ++++++++++++++++++++++
 pkgs/servers/dns/pdns-recursor/default.nix | 65 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 65 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdns-recursor/package.nix
 delete mode 100644 pkgs/servers/dns/pdns-recursor/default.nix

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
new file mode 100644
index 000000000000..e2ba9cf842fb
--- /dev/null
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -0,0 +1,65 @@
+{ lib, stdenv, fetchurl, pkg-config, boost, nixosTests
+, openssl, systemd, lua, luajit, protobuf
+, libsodium
+, curl
+, rustPlatform, cargo, rustc
+, enableProtoBuf ? false
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pdns-recursor";
+  version = "5.0.4";
+
+  src = fetchurl {
+    url = "https://downloads.powerdns.com/releases/pdns-recursor-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-1SqrEIoK2ei+HeIXmmk7uF6ZXGpNlYpQcC3Pee7I7yg=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) src;
+    sourceRoot = "pdns-recursor-${finalAttrs.version}/settings/rust";
+    hash = "sha256-XHzuYkO91TJNU2DYqMlafqrc2zR1WvIrNLjFHL2FcwA=";
+  };
+
+  cargoRoot = "settings/rust";
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+
+    rustPlatform.cargoSetupHook
+    pkg-config
+  ];
+  buildInputs = [
+    boost openssl systemd
+    lua luajit
+    libsodium
+    curl
+  ] ++ lib.optional enableProtoBuf protobuf;
+
+  configureFlags = [
+    "--enable-reproducible"
+    "--enable-systemd"
+    "--enable-dns-over-tls"
+    "sysconfdir=/etc/pdns-recursor"
+  ];
+
+  installFlags = [ "sysconfdir=$(out)/etc/pdns-recursor" ];
+
+  enableParallelBuilding = true;
+
+  passthru.tests = {
+    inherit (nixosTests) pdns-recursor ncdns;
+  };
+
+  meta = with lib; {
+    description = "A recursive DNS server";
+    homepage = "https://www.powerdns.com/";
+    platforms = platforms.linux;
+    badPlatforms = [
+      "i686-linux"  # a 64-bit time_t is needed
+    ];
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ rnhmjoj ];
+  };
+})
diff --git a/pkgs/servers/dns/pdns-recursor/default.nix b/pkgs/servers/dns/pdns-recursor/default.nix
deleted file mode 100644
index e2ba9cf842fb..000000000000
--- a/pkgs/servers/dns/pdns-recursor/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, boost, nixosTests
-, openssl, systemd, lua, luajit, protobuf
-, libsodium
-, curl
-, rustPlatform, cargo, rustc
-, enableProtoBuf ? false
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pdns-recursor";
-  version = "5.0.4";
-
-  src = fetchurl {
-    url = "https://downloads.powerdns.com/releases/pdns-recursor-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-1SqrEIoK2ei+HeIXmmk7uF6ZXGpNlYpQcC3Pee7I7yg=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit (finalAttrs) src;
-    sourceRoot = "pdns-recursor-${finalAttrs.version}/settings/rust";
-    hash = "sha256-XHzuYkO91TJNU2DYqMlafqrc2zR1WvIrNLjFHL2FcwA=";
-  };
-
-  cargoRoot = "settings/rust";
-
-  nativeBuildInputs = [
-    cargo
-    rustc
-
-    rustPlatform.cargoSetupHook
-    pkg-config
-  ];
-  buildInputs = [
-    boost openssl systemd
-    lua luajit
-    libsodium
-    curl
-  ] ++ lib.optional enableProtoBuf protobuf;
-
-  configureFlags = [
-    "--enable-reproducible"
-    "--enable-systemd"
-    "--enable-dns-over-tls"
-    "sysconfdir=/etc/pdns-recursor"
-  ];
-
-  installFlags = [ "sysconfdir=$(out)/etc/pdns-recursor" ];
-
-  enableParallelBuilding = true;
-
-  passthru.tests = {
-    inherit (nixosTests) pdns-recursor ncdns;
-  };
-
-  meta = with lib; {
-    description = "A recursive DNS server";
-    homepage = "https://www.powerdns.com/";
-    platforms = platforms.linux;
-    badPlatforms = [
-      "i686-linux"  # a 64-bit time_t is needed
-    ];
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ rnhmjoj ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d86301632c8b..8b0a0a704913 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27950,8 +27950,6 @@ with pkgs;
 
   dnsdist = callPackage ../servers/dns/dnsdist { };
 
-  pdns-recursor = callPackage ../servers/dns/pdns-recursor { };
-
   powertop = callPackage ../os-specific/linux/powertop { };
 
   pps-tools = callPackage ../os-specific/linux/pps-tools { };
