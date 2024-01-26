From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslogng: 4.5.0 -> 4.6.0
Date: Fri, 26 Jan 2024 22:00:44 +0000
Message-ID: <284119.patch.177ec1bbdd37@nixpkgs.nixlore.dev>
In-Reply-To: <284119@nixpkgs.nixlore.dev>
References: <284119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284119/commits/177ec1bbdd378c3d09330ba6b17db9990fa353dd
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syslogng/package.nix    | 126 ++++++++++++++++++++++++
 pkgs/tools/system/syslog-ng/default.nix | 125 -----------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 126 insertions(+), 127 deletions(-)
 create mode 100644 pkgs/by-name/sy/syslogng/package.nix
 delete mode 100644 pkgs/tools/system/syslog-ng/default.nix

diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
new file mode 100644
index 000000000000..7e95f78b1888
--- /dev/null
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -0,0 +1,126 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoconf-archive
+, autoreconfHook
+, bison
+, flex
+, openssl
+, libcap
+, curl
+, which
+, eventlog
+, pkg-config
+, glib
+, hiredis
+, systemd
+, perl
+, python3
+, riemann_c_client
+, protobufc
+, pcre
+, paho-mqtt-c
+, libnet
+, json_c
+, libuuid
+, libivykis
+, libxslt
+, docbook_xsl
+, pcre2
+, mongoc
+, rabbitmq-c
+, libesmtp
+, rdkafka
+, gperf
+}:
+let
+  python-deps = ps: with ps; [
+    boto3
+    botocore
+    cachetools
+    certifi
+    charset-normalizer
+    google-auth
+    idna
+    kubernetes
+    oauthlib
+    pyasn1
+    pyasn1-modules
+    python-dateutil
+    pyyaml
+    requests
+    requests-oauthlib
+    rsa
+    six
+    urllib3
+    websocket-client
+    ply
+  ];
+  py = python3.withPackages python-deps;
+in
+stdenv.mkDerivation rec {
+  pname = "syslog-ng";
+  version = "4.6.0";
+
+  src = fetchFromGitHub {
+    owner = "syslog-ng";
+    repo = "syslog-ng";
+    rev = "syslog-ng-${version}";
+    hash = "sha256-B9s7mprPpS4xc7mfJbsDaq2hB1rjYmuOnOnpu+NnMRs=";
+    fetchSubmodules = true;
+  };
+  nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config which bison flex libxslt perl gperf ];
+
+  buildInputs = [
+    libcap
+    curl
+    openssl
+    eventlog
+    glib
+    py
+    systemd
+    riemann_c_client
+    protobufc
+    pcre
+    libnet
+    json_c
+    libuuid
+    libivykis
+    mongoc
+    rabbitmq-c
+    libesmtp
+    pcre2
+    paho-mqtt-c
+    hiredis
+    rdkafka
+  ];
+
+  configureFlags = [
+    "--enable-manpages"
+    "--with-docbook=${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
+    "--enable-dynamic-linking"
+    "--enable-systemd"
+    "--enable-smtp"
+    "--with-python-packages=none"
+    "--with-hiredis=system"
+    "--with-ivykis=system"
+    "--with-librabbitmq-client=system"
+    "--with-mongoc=system"
+    "--with-jsonc=system"
+    "--with-systemd-journal=system"
+    "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
+    "--without-compile-date"
+  ];
+
+  outputs = [ "out" "man" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://www.syslog-ng.com";
+    description = "Next-generation syslogd with advanced networking and filtering capabilities";
+    license = with licenses; [ gpl2Plus lgpl21Plus ];
+    maintainers = with maintainers; [ vifino ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/system/syslog-ng/default.nix b/pkgs/tools/system/syslog-ng/default.nix
deleted file mode 100644
index 299988b8367c..000000000000
--- a/pkgs/tools/system/syslog-ng/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoconf-archive
-, autoreconfHook
-, bison
-, flex
-, openssl
-, libcap
-, curl
-, which
-, eventlog
-, pkg-config
-, glib
-, hiredis
-, systemd
-, perl
-, python3
-, riemann_c_client
-, protobufc
-, pcre
-, paho-mqtt-c
-, libnet
-, json_c
-, libuuid
-, libivykis
-, libxslt
-, docbook_xsl
-, pcre2
-, mongoc
-, rabbitmq-c
-, libesmtp
-, rdkafka
-}:
-let
-  python-deps = ps: with ps; [
-    boto3
-    botocore
-    cachetools
-    certifi
-    charset-normalizer
-    google-auth
-    idna
-    kubernetes
-    oauthlib
-    pyasn1
-    pyasn1-modules
-    python-dateutil
-    pyyaml
-    requests
-    requests-oauthlib
-    rsa
-    six
-    urllib3
-    websocket-client
-    ply
-  ];
-  py = python3.withPackages python-deps;
-in
-stdenv.mkDerivation rec {
-  pname = "syslog-ng";
-  version = "4.5.0";
-
-  src = fetchFromGitHub {
-    owner = "syslog-ng";
-    repo = "syslog-ng";
-    rev = "syslog-ng-${version}";
-    hash = "sha256-cWlTGACuHm8o2563Axh43Ks7EhYok6+V9mOkrYp4km8=";
-    fetchSubmodules = true;
-  };
-  nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config which bison flex libxslt perl ];
-
-  buildInputs = [
-    libcap
-    curl
-    openssl
-    eventlog
-    glib
-    py
-    systemd
-    riemann_c_client
-    protobufc
-    pcre
-    libnet
-    json_c
-    libuuid
-    libivykis
-    mongoc
-    rabbitmq-c
-    libesmtp
-    pcre2
-    paho-mqtt-c
-    hiredis
-    rdkafka
-  ];
-
-  configureFlags = [
-    "--enable-manpages"
-    "--with-docbook=${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
-    "--enable-dynamic-linking"
-    "--enable-systemd"
-    "--enable-smtp"
-    "--with-python-packages=none"
-    "--with-hiredis=system"
-    "--with-ivykis=system"
-    "--with-librabbitmq-client=system"
-    "--with-mongoc=system"
-    "--with-jsonc=system"
-    "--with-systemd-journal=system"
-    "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
-    "--without-compile-date"
-  ];
-
-  outputs = [ "out" "man" ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://www.syslog-ng.com";
-    description = "Next-generation syslogd with advanced networking and filtering capabilities";
-    license = with licenses; [ gpl2Plus lgpl21Plus ];
-    maintainers = with maintainers; [ vifino ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bab3ff8b0e2..f41d3feeccf7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6442,8 +6442,6 @@ with pkgs;
 
   skeema = callPackage ../tools/system/skeema { };
 
-  syslogng = callPackage ../tools/system/syslog-ng { };
-
   svt-av1 = callPackage ../tools/video/svt-av1 { };
 
   inherit (callPackages ../servers/rainloop { })
