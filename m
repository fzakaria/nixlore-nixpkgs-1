From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] snort: rename to snort2
Date: Wed, 12 Feb 2025 05:40:55 +0000
Message-ID: <381363.patch.ba3b6a7fe81d@nixpkgs.nixlore.dev>
In-Reply-To: <381363@nixpkgs.nixlore.dev>
References: <381363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381363/commits/ba3b6a7fe81d4d41bf88228d7fc7dfe80630ae11
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allow the introduction of the new version of snort (snort3+) which is
largely a rewrite of snort. leaving the origional version of snort here
as version 2 incase there are non-backward compatible deployments.

snort2 is largely unmaintained upstream.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/sn/snort/package.nix  | 68 -----------------------------
 pkgs/by-name/sn/snort2/package.nix | 70 ++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/sn/snort/package.nix
 create mode 100644 pkgs/by-name/sn/snort2/package.nix

diff --git a/pkgs/by-name/sn/snort/package.nix b/pkgs/by-name/sn/snort/package.nix
deleted file mode 100644
index 5fd3607b5d83..000000000000
--- a/pkgs/by-name/sn/snort/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  pkg-config,
-  luajit,
-  openssl,
-  fetchurl,
-  libpcap,
-  pcre,
-  libdnet,
-  daq,
-  zlib,
-  flex,
-  bison,
-  makeWrapper,
-  libtirpc,
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.9.20";
-  pname = "snort";
-
-  src = fetchurl {
-    name = "${pname}-${version}.tar.gz";
-    url = "https://snort.org/downloads/archive/snort/${pname}-${version}.tar.gz";
-    sha256 = "sha256-KUAOE/U7GDHguLEOwSJKHLqm3BUzpTIqIN2Au4S0mBw=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-  ];
-  buildInputs = [
-    luajit
-    openssl
-    libpcap
-    pcre
-    libdnet
-    daq
-    zlib
-    flex
-    bison
-    libtirpc
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--disable-static-daq"
-    "--enable-control-socket"
-    "--with-daq-includes=${daq}/includes"
-    "--with-daq-libraries=${daq}/lib"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/snort --add-flags "--daq-dir ${daq}/lib/daq --dynamic-preprocessor-lib-dir $out/lib/snort_dynamicpreprocessor/ --dynamic-engine-lib-dir $out/lib/snort_dynamicengine"
-  '';
-
-  meta = {
-    description = "Network intrusion prevention and detection system (IDS/IPS)";
-    homepage = "https://www.snort.org";
-    maintainers = with lib.maintainers; [ aycanirican ];
-    license = lib.licenses.gpl2;
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/by-name/sn/snort2/package.nix b/pkgs/by-name/sn/snort2/package.nix
new file mode 100644
index 000000000000..cb1e8185e7e1
--- /dev/null
+++ b/pkgs/by-name/sn/snort2/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  pkg-config,
+  luajit,
+  openssl,
+  fetchurl,
+  libpcap,
+  pcre,
+  libdnet,
+  daq,
+  zlib,
+  flex,
+  bison,
+  makeWrapper,
+  libtirpc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.9.20";
+  pname = "snort2";
+
+  # TODO: remove this package after 25.05 release
+  # https://github.com/NixOS/nixpkgs/pull/381363#issuecomment-2653483597
+  src = fetchurl rec {
+    name = "snort-${finalAttrs.version}.tar.gz";
+    url = "https://snort.org/downloads/snort/${name}";
+    sha256 = "sha256-KUAOE/U7GDHguLEOwSJKHLqm3BUzpTIqIN2Au4S0mBw=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [
+    luajit
+    openssl
+    libpcap
+    pcre
+    libdnet
+    daq
+    zlib
+    flex
+    bison
+    libtirpc
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--disable-static-daq"
+    "--enable-control-socket"
+    "--with-daq-includes=${daq}/includes"
+    "--with-daq-libraries=${daq}/lib"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/snort --add-flags "--daq-dir ${daq}/lib/daq --dynamic-preprocessor-lib-dir $out/lib/snort_dynamicpreprocessor/ --dynamic-engine-lib-dir $out/lib/snort_dynamicengine"
+  '';
+
+  meta = {
+    description = "Network intrusion prevention and detection system (IDS/IPS)";
+    homepage = "https://www.snort.org";
+    maintainers = with lib.maintainers; [ aycanirican ];
+    license = lib.licenses.gpl2;
+    platforms = with lib.platforms; linux;
+  };
+})
