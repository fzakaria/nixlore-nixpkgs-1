From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rabbitmq-server: move to by-name hierarchy
Date: Sun, 24 Nov 2024 09:25:18 +0000
Message-ID: <358653.patch.d1761537ac54@nixpkgs.nixlore.dev>
In-Reply-To: <358653@nixpkgs.nixlore.dev>
References: <358653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358653/commits/d1761537ac54922496276856531bf1921f0f59bf
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbitmq-server/package.nix   | 121 ++++++++++++++++++
 pkgs/servers/amqp/rabbitmq-server/default.nix | 121 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 122 insertions(+), 122 deletions(-)
 create mode 100644 pkgs/by-name/ra/rabbitmq-server/package.nix
 delete mode 100644 pkgs/servers/amqp/rabbitmq-server/default.nix

diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
new file mode 100644
index 000000000000..949198944872
--- /dev/null
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  erlang,
+  elixir,
+  python3,
+  libxml2,
+  libxslt,
+  xmlto,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  zip,
+  unzip,
+  rsync,
+  getconf,
+  socat,
+  procps,
+  coreutils,
+  gnused,
+  systemd,
+  glibcLocales,
+  nixosTests,
+  which,
+}:
+
+let
+  runtimePath = lib.makeBinPath (
+    [
+      erlang
+      getconf # for getting memory limits
+      socat
+      gnused
+      coreutils # used by helper scripts
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      procps # the built-in macOS version has extra entitlements to read rss
+      systemd # for systemd unit activation check
+    ]
+  );
+in
+
+stdenv.mkDerivation rec {
+  pname = "rabbitmq-server";
+  version = "4.0.4";
+
+  # when updating, consider bumping elixir version in all-packages.nix
+  src = fetchurl {
+    url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${version}/${pname}-${version}.tar.xz";
+    hash = "sha256-7ff/BFXH0MiMEV+GsfCnBPGGlgPht6gM0K43V2ogtHc=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    xmlto
+    docbook_xml_dtd_45
+    docbook_xsl
+    zip
+    rsync
+    python3
+    which
+  ];
+
+  buildInputs = [
+    erlang
+    elixir
+    libxml2
+    libxslt
+    glibcLocales
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
+  installFlags = [
+    "PREFIX=${placeholder "out"}"
+    "RMQ_ERLAPP_DIR=${placeholder "out"}"
+  ];
+
+  installTargets = [
+    "install"
+    "install-man"
+  ];
+
+  preBuild = ''
+    export LANG=C.UTF-8 # fix elixir locale warning
+  '';
+
+  postInstall = ''
+    # rabbitmq-env calls to sed/coreutils, so provide everything early
+    sed -i $out/sbin/rabbitmq-env -e '2s|^|PATH=${runtimePath}\''${PATH:+:}\$PATH/\n|'
+
+    # We know exactly where rabbitmq is gonna be, so we patch that into the env-script.
+    # By doing it early we make sure that auto-detection for this will
+    # never be executed (somewhere below in the script).
+    sed -i $out/sbin/rabbitmq-env -e "2s|^|RABBITMQ_SCRIPTS_DIR=$out/sbin\n|"
+
+    # there’s a few stray files that belong into share
+    mkdir -p $doc/share/doc/rabbitmq-server
+    mv $out/LICENSE* $doc/share/doc/rabbitmq-server
+
+    # and an unecessarily copied INSTALL file
+    rm $out/INSTALL
+  '';
+
+  passthru.tests = {
+    vm-test = nixosTests.rabbitmq;
+  };
+
+  meta = {
+    homepage = "https://www.rabbitmq.com/";
+    description = "Implementation of the AMQP messaging protocol";
+    changelog = "https://github.com/rabbitmq/rabbitmq-server/releases/tag/v${version}";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ samueltardieu ];
+  };
+}
diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
deleted file mode 100644
index 949198944872..000000000000
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  erlang,
-  elixir,
-  python3,
-  libxml2,
-  libxslt,
-  xmlto,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  zip,
-  unzip,
-  rsync,
-  getconf,
-  socat,
-  procps,
-  coreutils,
-  gnused,
-  systemd,
-  glibcLocales,
-  nixosTests,
-  which,
-}:
-
-let
-  runtimePath = lib.makeBinPath (
-    [
-      erlang
-      getconf # for getting memory limits
-      socat
-      gnused
-      coreutils # used by helper scripts
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      procps # the built-in macOS version has extra entitlements to read rss
-      systemd # for systemd unit activation check
-    ]
-  );
-in
-
-stdenv.mkDerivation rec {
-  pname = "rabbitmq-server";
-  version = "4.0.4";
-
-  # when updating, consider bumping elixir version in all-packages.nix
-  src = fetchurl {
-    url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-7ff/BFXH0MiMEV+GsfCnBPGGlgPht6gM0K43V2ogtHc=";
-  };
-
-  nativeBuildInputs = [
-    unzip
-    xmlto
-    docbook_xml_dtd_45
-    docbook_xsl
-    zip
-    rsync
-    python3
-    which
-  ];
-
-  buildInputs = [
-    erlang
-    elixir
-    libxml2
-    libxslt
-    glibcLocales
-  ];
-
-  outputs = [
-    "out"
-    "man"
-    "doc"
-  ];
-
-  installFlags = [
-    "PREFIX=${placeholder "out"}"
-    "RMQ_ERLAPP_DIR=${placeholder "out"}"
-  ];
-
-  installTargets = [
-    "install"
-    "install-man"
-  ];
-
-  preBuild = ''
-    export LANG=C.UTF-8 # fix elixir locale warning
-  '';
-
-  postInstall = ''
-    # rabbitmq-env calls to sed/coreutils, so provide everything early
-    sed -i $out/sbin/rabbitmq-env -e '2s|^|PATH=${runtimePath}\''${PATH:+:}\$PATH/\n|'
-
-    # We know exactly where rabbitmq is gonna be, so we patch that into the env-script.
-    # By doing it early we make sure that auto-detection for this will
-    # never be executed (somewhere below in the script).
-    sed -i $out/sbin/rabbitmq-env -e "2s|^|RABBITMQ_SCRIPTS_DIR=$out/sbin\n|"
-
-    # there’s a few stray files that belong into share
-    mkdir -p $doc/share/doc/rabbitmq-server
-    mv $out/LICENSE* $doc/share/doc/rabbitmq-server
-
-    # and an unecessarily copied INSTALL file
-    rm $out/INSTALL
-  '';
-
-  passthru.tests = {
-    vm-test = nixosTests.rabbitmq;
-  };
-
-  meta = {
-    homepage = "https://www.rabbitmq.com/";
-    description = "Implementation of the AMQP messaging protocol";
-    changelog = "https://github.com/rabbitmq/rabbitmq-server/releases/tag/v${version}";
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ samueltardieu ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffccc8a2dcf2..4f0306e00e5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12177,7 +12177,7 @@ with pkgs;
 
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
-  rabbitmq-server = callPackage ../servers/amqp/rabbitmq-server rec {
+  rabbitmq-server = callPackage ../by-name/ra/rabbitmq-server/package.nix rec {
     erlang = erlang_27;
     elixir = pkgs.elixir.override { inherit erlang; };
   };
