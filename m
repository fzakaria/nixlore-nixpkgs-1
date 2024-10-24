From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ejabberd: move to by-name
Date: Thu, 24 Oct 2024 09:20:54 +0000
Message-ID: <350903.patch.98c97d6d88a7@nixpkgs.nixlore.dev>
In-Reply-To: <350903@nixpkgs.nixlore.dev>
References: <350903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350903/commits/98c97d6d88a79751e641448da4e5f8a507f365b1
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix      | 167 +++++++++++++
 pkgs/by-name/ej/ejabberd/rebar-deps.nix   | 278 ++++++++++++++++++++++
 pkgs/servers/xmpp/ejabberd/default.nix    | 167 -------------
 pkgs/servers/xmpp/ejabberd/rebar-deps.nix | 278 ----------------------
 pkgs/top-level/all-packages.nix           |   2 -
 5 files changed, 445 insertions(+), 447 deletions(-)
 create mode 100644 pkgs/by-name/ej/ejabberd/package.nix
 create mode 100644 pkgs/by-name/ej/ejabberd/rebar-deps.nix
 delete mode 100644 pkgs/servers/xmpp/ejabberd/default.nix
 delete mode 100644 pkgs/servers/xmpp/ejabberd/rebar-deps.nix

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
new file mode 100644
index 000000000000..d6dab1fef44b
--- /dev/null
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -0,0 +1,167 @@
+{ stdenv, makeWrapper, lib, fetchurl, libpng, libjpeg, libwebp
+, erlang, openssl, expat, libyaml, bash, gnused, gnugrep, coreutils, util-linux, procps, gd
+, autoreconfHook
+, gawk
+, rebar3WithPlugins
+, fetchFromGitHub
+, fetchgit
+, fetchHex
+, beamPackages
+, nixosTests
+, withMysql ? false
+, withPgsql ? false
+, withSqlite ? false, sqlite
+, withPam ? false, pam
+, withZlib ? true, zlib
+, withSip ? false
+, withLua ? false
+, withTools ? false
+, withRedis ? false
+, withImagemagick ? false, imagemagick
+}:
+
+let
+  ctlpath = lib.makeBinPath [ bash gnused gnugrep gawk coreutils util-linux procps ];
+
+  provider_asn1 = beamPackages.buildRebar3 {
+    name = "provider_asn1";
+    version = "0.3.0";
+    src = fetchHex {
+      pkg = "provider_asn1";
+      version = "0.3.0";
+      sha256 = "sha256-MuelWYZi01rBut8jM6a5alMZizPGZoBE/LveSRu/+wU=";
+    };
+    beamDeps = [ ];
+  };
+  rebar3_hex = beamPackages.buildRebar3 {
+    name = "rebar3_hex";
+    version = "7.0.7";
+    src = fetchHex {
+      pkg = "rebar3_hex";
+      version = "7.0.7";
+      sha256 = "sha256-1S2igSwiInATUgULZ1E6e2dK6YI5gvRffHRfF1Gg5Ok=";
+    };
+    beamDeps = [ ];
+  };
+
+  allBeamDeps = import ./rebar-deps.nix {  # TODO(@chuangzhu) add updateScript
+    inherit fetchHex fetchgit fetchFromGitHub;
+    builder = lib.makeOverridable beamPackages.buildRebar3;
+
+    overrides = final: prev: {
+      jiffy = prev.jiffy.override { buildPlugins = [ beamPackages.pc ]; };
+      cache_tab = prev.cache_tab.override { buildPlugins = [ beamPackages.pc ]; };
+      mqtree = prev.mqtree.override { buildPlugins = [ beamPackages.pc ]; };
+      stringprep = prev.stringprep.override { buildPlugins = [ beamPackages.pc ]; };
+      p1_acme = prev.p1_acme.override { buildPlugins = [ beamPackages.pc ]; };
+      eimp = prev.eimp.override {
+        buildInputs = [ gd libwebp libpng libjpeg ];
+        buildPlugins = [ beamPackages.pc ];
+      };
+      fast_tls = prev.fast_tls.override {
+        buildInputs = [ openssl ];
+        buildPlugins = [ beamPackages.pc ];
+      };
+      fast_xml = prev.fast_xml.override {
+        buildInputs = [ expat ];
+        buildPlugins = [ beamPackages.pc ];
+      };
+      fast_yaml = prev.fast_yaml.override {
+        buildInputs = [ libyaml ];
+        buildPlugins = [ beamPackages.pc ];
+      };
+      xmpp = prev.xmpp.override {
+        buildPlugins = [ beamPackages.pc provider_asn1 ];
+      };
+      # Optional deps
+      sqlite3 = prev.sqlite3.override {
+        buildInputs = [ sqlite ];
+        buildPlugins = [ beamPackages.pc ];
+      };
+      p1_mysql = prev.p1_acme.override { buildPlugins = [ beamPackages.pc ]; };
+      epam = prev.epam.override {
+        buildInputs = [ pam ];
+        buildPlugins = [ beamPackages.pc ];
+      };
+      esip = prev.esip.override { buildPlugins = [ beamPackages.pc ]; };
+      ezlib = prev.ezlib.override {
+        buildInputs = [ zlib ];
+        buildPlugins = [ beamPackages.pc ];
+      };
+    };
+  };
+
+  beamDeps = builtins.removeAttrs allBeamDeps [ "sqlite3" "p1_pgsql" "p1_mysql" "luerl" "esip" "eredis" "epam" "ezlib" ];
+
+in stdenv.mkDerivation rec {
+  pname = "ejabberd";
+  version = "24.07";
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoreconfHook
+    (rebar3WithPlugins { plugins = [ provider_asn1 rebar3_hex ]; })
+  ];
+
+  buildInputs = [ erlang ]
+    ++ builtins.attrValues beamDeps
+    ++ lib.optional withMysql allBeamDeps.p1_mysql
+    ++ lib.optional withPgsql allBeamDeps.p1_pgsql
+    ++ lib.optional withSqlite allBeamDeps.sqlite3
+    ++ lib.optional withPam allBeamDeps.epam
+    ++ lib.optional withZlib allBeamDeps.ezlib
+    ++ lib.optional withSip allBeamDeps.esip
+    ++ lib.optional withLua allBeamDeps.luerl
+    ++ lib.optional withRedis allBeamDeps.eredis
+  ;
+
+  src = fetchurl {
+    url = "https://www.process-one.net/downloads/downloads-action.php?file=/${version}/ejabberd-${version}.tar.gz";
+    hash = "sha256-wPt0asuoGl20Hel8A5aMH2gaE7G2waiVtxguM4IMGNk=";
+    # remember to update rebar-deps.nix
+  };
+
+  passthru.tests = {
+    inherit (nixosTests) ejabberd;
+  };
+
+  configureFlags = [
+    (lib.enableFeature withMysql "mysql")
+    (lib.enableFeature withPgsql "pgsql")
+    (lib.enableFeature withSqlite "sqlite")
+    (lib.enableFeature withPam "pam")
+    (lib.enableFeature withZlib "zlib")
+    (lib.enableFeature withSip "sip")
+    (lib.enableFeature withLua "lua")
+    (lib.enableFeature withTools "tools")
+    (lib.enableFeature withRedis "redis")
+  ] ++ lib.optional withSqlite "--with-sqlite3=${sqlite.dev}";
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    patchShebangs .
+    mkdir -p _build/default/lib
+    touch _build/default/lib/.got
+    touch _build/default/lib/.built
+  '';
+
+  REBAR_IGNORE_DEPS = 1;
+
+  postInstall = ''
+    sed -i \
+      -e '2iexport PATH=${ctlpath}:$PATH' \
+      -e "s,\(^ *ERL_LIBS=.*\),\1:$ERL_LIBS," \
+      $out/sbin/ejabberdctl
+    ${lib.optionalString withImagemagick ''wrapProgram $out/lib/ejabberd-*/priv/bin/captcha.sh --prefix PATH : "${lib.makeBinPath [ imagemagick ]}"''}
+  '';
+
+  meta = with lib; {
+    description = "Open-source XMPP application server written in Erlang";
+    mainProgram = "ejabberdctl";
+    license = licenses.gpl2Plus;
+    homepage = "https://www.ejabberd.im";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ sander abbradar chuangzhu ];
+  };
+}
diff --git a/pkgs/by-name/ej/ejabberd/rebar-deps.nix b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
new file mode 100644
index 000000000000..db5899e27115
--- /dev/null
+++ b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
@@ -0,0 +1,278 @@
+# Generated by rebar3_nix
+let fetchOnly = { src, ... }: src;
+in { builder ? fetchOnly, fetchHex, fetchgit, fetchFromGitHub, overrides ? (x: y: { }) }:
+let
+  self = packages // (overrides self packages);
+  packages = with self; {
+    unicode_util_compat = builder {
+      name = "unicode_util_compat";
+      version = "0.7.0";
+      src = fetchHex {
+        pkg = "unicode_util_compat";
+        version = "0.7.0";
+        sha256 = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
+      };
+      beamDeps = [ ];
+    };
+    jiffy = builder {
+      name = "jiffy";
+      version = "1.1.2";
+      src = fetchHex {
+        pkg = "jiffy";
+        version = "1.1.2";
+        sha256 = "sha256-u2G8Qqcgu9M8sJpBDki7eaYQEsdMuLPnXybZiEhc84E=";
+      };
+      beamDeps = [ ];
+    };
+    base64url = builder {
+      name = "base64url";
+      version = "1.0.1";
+      src = fetchHex {
+        pkg = "base64url";
+        version = "1.0.1";
+        sha256 = "sha256-+bOt1HMaAqmwQQOYtHWzPnVmppU2Ujemve4btEdxn1w=";
+      };
+      beamDeps = [ ];
+    };
+    yconf = builder {
+      name = "yconf";
+      version = "1.0.16";
+      src = fetchHex {
+        pkg = "yconf";
+        version = "1.0.16";
+        sha256 = "sha256-6UeBMnPzhxHHsuWo5KzJpRx7voVPdEo0X2AwCzhYbIk=";
+      };
+      beamDeps = [ fast_yaml ];
+    };
+    xmpp = builder {
+      name = "xmpp";
+      version = "1.8.3";
+      src = fetchHex {
+        pkg = "xmpp";
+        version = "1.8.3";
+        sha256 = "sha256-7XAGX5qJqBjc/0O3TAgMnn9PFBThBRvt23KA24Ca9xE=";
+      };
+      beamDeps = [ ezlib fast_tls fast_xml idna p1_utils stringprep ];
+    };
+    stun = builder {
+      name = "stun";
+      version = "1.2.14";
+      src = fetchHex {
+        pkg = "stun";
+        version = "1.2.14";
+        sha256 = "sha256-4TSAext6jf/ZTmTu/uAOZce0BC89FOFvj0NWbSA3FYM=";
+      };
+      beamDeps = [ fast_tls p1_utils ];
+    };
+    stringprep = builder {
+      name = "stringprep";
+      version = "1.0.30";
+      src = fetchHex {
+        pkg = "stringprep";
+        version = "1.0.30";
+        sha256 = "sha256-9vybM4SgOHeDD4my84WAyvP0onRIpKMz1qjDl1wiC5o=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+    sqlite3 = builder {
+      name = "sqlite3";
+      version = "1.1.15";
+      src = fetchHex {
+        pkg = "sqlite3";
+        version = "1.1.15";
+        sha256 = "sha256-PAuk4TMiwq1J3k4t3SgxE2at3lS+ro26nZ44iPadKFc=";
+      };
+      beamDeps = [ ];
+    };
+    pkix = builder {
+      name = "pkix";
+      version = "1.0.10";
+      src = fetchHex {
+        pkg = "pkix";
+        version = "1.0.10";
+        sha256 = "sha256-4CFk+DCUyxJMQbGrKJiKYV1Uua3DhXXwDxmll6OsXQ4=";
+      };
+      beamDeps = [ ];
+    };
+    p1_utils = builder {
+      name = "p1_utils";
+      version = "1.0.26";
+      src = fetchHex {
+        pkg = "p1_utils";
+        version = "1.0.26";
+        sha256 = "sha256-0DeejBFWuYvWT4Epwd4CL8yk8v23SGznO/DtLDN2sEw=";
+      };
+      beamDeps = [ ];
+    };
+    p1_pgsql = builder {
+      name = "p1_pgsql";
+      version = "1.1.27";
+      src = fetchHex {
+        pkg = "p1_pgsql";
+        version = "1.1.27";
+        sha256 = "sha256-jk0adgLLaHgOVdidxamy4arKP08e49GiXy+MPSNk/7k=";
+      };
+      beamDeps = [ xmpp ];
+    };
+    p1_oauth2 = builder {
+      name = "p1_oauth2";
+      version = "0.6.14";
+      src = fetchHex {
+        pkg = "p1_oauth2";
+        version = "0.6.14";
+        sha256 = "sha256-H9OsR05Dci2dWofG34029pjth697uBy7tmNhRR2Zro8=";
+      };
+      beamDeps = [ ];
+    };
+    p1_mysql = builder {
+      name = "p1_mysql";
+      version = "1.0.24";
+      src = fetchHex {
+        pkg = "p1_mysql";
+        version = "1.0.24";
+        sha256 = "sha256-8FiGX2Qlf1B6LGpa/zabE3XbyzCz1CWNrU8bPq/7ZV8=";
+      };
+      beamDeps = [ ];
+    };
+    p1_acme = builder {
+      name = "p1_acme";
+      version = "1.0.23";
+      src = fetchHex {
+        pkg = "p1_acme";
+        version = "1.0.23";
+        sha256 = "sha256-jOGW8m49IuoQt4CRIpUEZYeMEn+Adn4yUgeu1+jQ3Vk=";
+      };
+      beamDeps = [ base64url idna jiffy jose yconf ];
+    };
+    mqtree = builder {
+      name = "mqtree";
+      version = "1.0.17";
+      src = fetchHex {
+        pkg = "mqtree";
+        version = "1.0.17";
+        sha256 = "sha256-X+i3z4+8R4PQ/OuUZUrCu/MkKljNA5fSSd7YrgIb4qM=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+    luerl = builder {
+      name = "luerl";
+      version = "1.2.0";
+      src = fetchHex {
+        pkg = "luerl";
+        version = "1.2.0";
+        sha256 = "sha256-nK/U9glP8PWp0nj9gdYNPgJsggvftsrNSxvZCfIbUl0=";
+      };
+      beamDeps = [ ];
+    };
+    jose = builder {
+      name = "jose";
+      version = "1.11.10";
+      src = fetchHex {
+        pkg = "jose";
+        version = "1.11.10";
+        sha256 = "sha256-DWzTb/i6F02ykUj8EStYQhhraKkM6fwrPsOv52WT5hQ=";
+      };
+      beamDeps = [ ];
+    };
+    idna = builder {
+      name = "idna";
+      version = "6.1.1";
+      src = fetchHex {
+        pkg = "idna";
+        version = "6.1.1";
+        sha256 = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
+      };
+      beamDeps = [ unicode_util_compat ];
+    };
+    fast_yaml = builder {
+      name = "fast_yaml";
+      version = "1.0.37";
+      src = fetchHex {
+        pkg = "fast_yaml";
+        version = "1.0.37";
+        sha256 = "sha256-jehochv34hckFPfTFI7eDzySK0lkVc1iXdXEQpUVp2k=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+    fast_xml = builder {
+      name = "fast_xml";
+      version = "1.1.52";
+      src = fetchHex {
+        pkg = "fast_xml";
+        version = "1.1.52";
+        sha256 = "sha256-eVGSOQ4G0rZQFqaZC7+lcn9KJtKRSAixw8mjLu3NG/0=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+    fast_tls = builder {
+      name = "fast_tls";
+      version = "1.1.21";
+      src = fetchHex {
+        pkg = "fast_tls";
+        version = "1.1.21";
+        sha256 = "sha256-ExVCkTk3Al5IzYCqgfADWWhtVQG3ViHnICaoe1IpUFs=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+    ezlib = builder {
+      name = "ezlib";
+      version = "1.0.13";
+      src = fetchHex {
+        pkg = "ezlib";
+        version = "1.0.13";
+        sha256 = "sha256-nuYqs/jtVaD9EalWn8uORYaD+VV1QXJyGSsGnwkqv7s=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+    esip = builder {
+      name = "esip";
+      version = "1.0.54";
+      src = fetchHex {
+        pkg = "esip";
+        version = "1.0.54";
+        sha256 = "sha256-gYevgZ1yWc2t2vaXJsI572BMmwsCmKXy0+aHv14iN+4=";
+      };
+      beamDeps = [ fast_tls p1_utils stun ];
+    };
+    eredis = builder {
+      name = "eredis";
+      version = "1.2.0";
+      src = fetchHex {
+        pkg = "eredis";
+        version = "1.2.0";
+        sha256 = "sha256-2bWr7ywsirqPMqoBggPgs9yLEVd3OyVKsdTCACMX8eE=";
+      };
+      beamDeps = [ ];
+    };
+    epam = builder {
+      name = "epam";
+      version = "1.0.14";
+      src = fetchHex {
+        pkg = "epam";
+        version = "1.0.14";
+        sha256 = "sha256-LzRJ5yiFpypsKoQ/VhrdD8L3DXoh9hRWkwpUdHPU2Yk=";
+      };
+      beamDeps = [ ];
+    };
+    eimp = builder {
+      name = "eimp";
+      version = "1.0.23";
+      src = fetchHex {
+        pkg = "eimp";
+        version = "1.0.23";
+        sha256 = "sha256-kHx4ACPLKJPk/Evb5qTwLDVZE4Yqxn8OzCZgXoFrYoo=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+    cache_tab = builder {
+      name = "cache_tab";
+      version = "1.0.31";
+      src = fetchHex {
+        pkg = "cache_tab";
+        version = "1.0.31";
+        sha256 = "sha256-hYK2CkoJskfvhjVbqeB/zp4R7cA0WndckXH5cccrY1E=";
+      };
+      beamDeps = [ p1_utils ];
+    };
+  };
+in self
diff --git a/pkgs/servers/xmpp/ejabberd/default.nix b/pkgs/servers/xmpp/ejabberd/default.nix
deleted file mode 100644
index d6dab1fef44b..000000000000
--- a/pkgs/servers/xmpp/ejabberd/default.nix
+++ /dev/null
@@ -1,167 +0,0 @@
-{ stdenv, makeWrapper, lib, fetchurl, libpng, libjpeg, libwebp
-, erlang, openssl, expat, libyaml, bash, gnused, gnugrep, coreutils, util-linux, procps, gd
-, autoreconfHook
-, gawk
-, rebar3WithPlugins
-, fetchFromGitHub
-, fetchgit
-, fetchHex
-, beamPackages
-, nixosTests
-, withMysql ? false
-, withPgsql ? false
-, withSqlite ? false, sqlite
-, withPam ? false, pam
-, withZlib ? true, zlib
-, withSip ? false
-, withLua ? false
-, withTools ? false
-, withRedis ? false
-, withImagemagick ? false, imagemagick
-}:
-
-let
-  ctlpath = lib.makeBinPath [ bash gnused gnugrep gawk coreutils util-linux procps ];
-
-  provider_asn1 = beamPackages.buildRebar3 {
-    name = "provider_asn1";
-    version = "0.3.0";
-    src = fetchHex {
-      pkg = "provider_asn1";
-      version = "0.3.0";
-      sha256 = "sha256-MuelWYZi01rBut8jM6a5alMZizPGZoBE/LveSRu/+wU=";
-    };
-    beamDeps = [ ];
-  };
-  rebar3_hex = beamPackages.buildRebar3 {
-    name = "rebar3_hex";
-    version = "7.0.7";
-    src = fetchHex {
-      pkg = "rebar3_hex";
-      version = "7.0.7";
-      sha256 = "sha256-1S2igSwiInATUgULZ1E6e2dK6YI5gvRffHRfF1Gg5Ok=";
-    };
-    beamDeps = [ ];
-  };
-
-  allBeamDeps = import ./rebar-deps.nix {  # TODO(@chuangzhu) add updateScript
-    inherit fetchHex fetchgit fetchFromGitHub;
-    builder = lib.makeOverridable beamPackages.buildRebar3;
-
-    overrides = final: prev: {
-      jiffy = prev.jiffy.override { buildPlugins = [ beamPackages.pc ]; };
-      cache_tab = prev.cache_tab.override { buildPlugins = [ beamPackages.pc ]; };
-      mqtree = prev.mqtree.override { buildPlugins = [ beamPackages.pc ]; };
-      stringprep = prev.stringprep.override { buildPlugins = [ beamPackages.pc ]; };
-      p1_acme = prev.p1_acme.override { buildPlugins = [ beamPackages.pc ]; };
-      eimp = prev.eimp.override {
-        buildInputs = [ gd libwebp libpng libjpeg ];
-        buildPlugins = [ beamPackages.pc ];
-      };
-      fast_tls = prev.fast_tls.override {
-        buildInputs = [ openssl ];
-        buildPlugins = [ beamPackages.pc ];
-      };
-      fast_xml = prev.fast_xml.override {
-        buildInputs = [ expat ];
-        buildPlugins = [ beamPackages.pc ];
-      };
-      fast_yaml = prev.fast_yaml.override {
-        buildInputs = [ libyaml ];
-        buildPlugins = [ beamPackages.pc ];
-      };
-      xmpp = prev.xmpp.override {
-        buildPlugins = [ beamPackages.pc provider_asn1 ];
-      };
-      # Optional deps
-      sqlite3 = prev.sqlite3.override {
-        buildInputs = [ sqlite ];
-        buildPlugins = [ beamPackages.pc ];
-      };
-      p1_mysql = prev.p1_acme.override { buildPlugins = [ beamPackages.pc ]; };
-      epam = prev.epam.override {
-        buildInputs = [ pam ];
-        buildPlugins = [ beamPackages.pc ];
-      };
-      esip = prev.esip.override { buildPlugins = [ beamPackages.pc ]; };
-      ezlib = prev.ezlib.override {
-        buildInputs = [ zlib ];
-        buildPlugins = [ beamPackages.pc ];
-      };
-    };
-  };
-
-  beamDeps = builtins.removeAttrs allBeamDeps [ "sqlite3" "p1_pgsql" "p1_mysql" "luerl" "esip" "eredis" "epam" "ezlib" ];
-
-in stdenv.mkDerivation rec {
-  pname = "ejabberd";
-  version = "24.07";
-
-  nativeBuildInputs = [
-    makeWrapper
-    autoreconfHook
-    (rebar3WithPlugins { plugins = [ provider_asn1 rebar3_hex ]; })
-  ];
-
-  buildInputs = [ erlang ]
-    ++ builtins.attrValues beamDeps
-    ++ lib.optional withMysql allBeamDeps.p1_mysql
-    ++ lib.optional withPgsql allBeamDeps.p1_pgsql
-    ++ lib.optional withSqlite allBeamDeps.sqlite3
-    ++ lib.optional withPam allBeamDeps.epam
-    ++ lib.optional withZlib allBeamDeps.ezlib
-    ++ lib.optional withSip allBeamDeps.esip
-    ++ lib.optional withLua allBeamDeps.luerl
-    ++ lib.optional withRedis allBeamDeps.eredis
-  ;
-
-  src = fetchurl {
-    url = "https://www.process-one.net/downloads/downloads-action.php?file=/${version}/ejabberd-${version}.tar.gz";
-    hash = "sha256-wPt0asuoGl20Hel8A5aMH2gaE7G2waiVtxguM4IMGNk=";
-    # remember to update rebar-deps.nix
-  };
-
-  passthru.tests = {
-    inherit (nixosTests) ejabberd;
-  };
-
-  configureFlags = [
-    (lib.enableFeature withMysql "mysql")
-    (lib.enableFeature withPgsql "pgsql")
-    (lib.enableFeature withSqlite "sqlite")
-    (lib.enableFeature withPam "pam")
-    (lib.enableFeature withZlib "zlib")
-    (lib.enableFeature withSip "sip")
-    (lib.enableFeature withLua "lua")
-    (lib.enableFeature withTools "tools")
-    (lib.enableFeature withRedis "redis")
-  ] ++ lib.optional withSqlite "--with-sqlite3=${sqlite.dev}";
-
-  enableParallelBuilding = true;
-
-  postPatch = ''
-    patchShebangs .
-    mkdir -p _build/default/lib
-    touch _build/default/lib/.got
-    touch _build/default/lib/.built
-  '';
-
-  REBAR_IGNORE_DEPS = 1;
-
-  postInstall = ''
-    sed -i \
-      -e '2iexport PATH=${ctlpath}:$PATH' \
-      -e "s,\(^ *ERL_LIBS=.*\),\1:$ERL_LIBS," \
-      $out/sbin/ejabberdctl
-    ${lib.optionalString withImagemagick ''wrapProgram $out/lib/ejabberd-*/priv/bin/captcha.sh --prefix PATH : "${lib.makeBinPath [ imagemagick ]}"''}
-  '';
-
-  meta = with lib; {
-    description = "Open-source XMPP application server written in Erlang";
-    mainProgram = "ejabberdctl";
-    license = licenses.gpl2Plus;
-    homepage = "https://www.ejabberd.im";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ sander abbradar chuangzhu ];
-  };
-}
diff --git a/pkgs/servers/xmpp/ejabberd/rebar-deps.nix b/pkgs/servers/xmpp/ejabberd/rebar-deps.nix
deleted file mode 100644
index db5899e27115..000000000000
--- a/pkgs/servers/xmpp/ejabberd/rebar-deps.nix
+++ /dev/null
@@ -1,278 +0,0 @@
-# Generated by rebar3_nix
-let fetchOnly = { src, ... }: src;
-in { builder ? fetchOnly, fetchHex, fetchgit, fetchFromGitHub, overrides ? (x: y: { }) }:
-let
-  self = packages // (overrides self packages);
-  packages = with self; {
-    unicode_util_compat = builder {
-      name = "unicode_util_compat";
-      version = "0.7.0";
-      src = fetchHex {
-        pkg = "unicode_util_compat";
-        version = "0.7.0";
-        sha256 = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
-      };
-      beamDeps = [ ];
-    };
-    jiffy = builder {
-      name = "jiffy";
-      version = "1.1.2";
-      src = fetchHex {
-        pkg = "jiffy";
-        version = "1.1.2";
-        sha256 = "sha256-u2G8Qqcgu9M8sJpBDki7eaYQEsdMuLPnXybZiEhc84E=";
-      };
-      beamDeps = [ ];
-    };
-    base64url = builder {
-      name = "base64url";
-      version = "1.0.1";
-      src = fetchHex {
-        pkg = "base64url";
-        version = "1.0.1";
-        sha256 = "sha256-+bOt1HMaAqmwQQOYtHWzPnVmppU2Ujemve4btEdxn1w=";
-      };
-      beamDeps = [ ];
-    };
-    yconf = builder {
-      name = "yconf";
-      version = "1.0.16";
-      src = fetchHex {
-        pkg = "yconf";
-        version = "1.0.16";
-        sha256 = "sha256-6UeBMnPzhxHHsuWo5KzJpRx7voVPdEo0X2AwCzhYbIk=";
-      };
-      beamDeps = [ fast_yaml ];
-    };
-    xmpp = builder {
-      name = "xmpp";
-      version = "1.8.3";
-      src = fetchHex {
-        pkg = "xmpp";
-        version = "1.8.3";
-        sha256 = "sha256-7XAGX5qJqBjc/0O3TAgMnn9PFBThBRvt23KA24Ca9xE=";
-      };
-      beamDeps = [ ezlib fast_tls fast_xml idna p1_utils stringprep ];
-    };
-    stun = builder {
-      name = "stun";
-      version = "1.2.14";
-      src = fetchHex {
-        pkg = "stun";
-        version = "1.2.14";
-        sha256 = "sha256-4TSAext6jf/ZTmTu/uAOZce0BC89FOFvj0NWbSA3FYM=";
-      };
-      beamDeps = [ fast_tls p1_utils ];
-    };
-    stringprep = builder {
-      name = "stringprep";
-      version = "1.0.30";
-      src = fetchHex {
-        pkg = "stringprep";
-        version = "1.0.30";
-        sha256 = "sha256-9vybM4SgOHeDD4my84WAyvP0onRIpKMz1qjDl1wiC5o=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-    sqlite3 = builder {
-      name = "sqlite3";
-      version = "1.1.15";
-      src = fetchHex {
-        pkg = "sqlite3";
-        version = "1.1.15";
-        sha256 = "sha256-PAuk4TMiwq1J3k4t3SgxE2at3lS+ro26nZ44iPadKFc=";
-      };
-      beamDeps = [ ];
-    };
-    pkix = builder {
-      name = "pkix";
-      version = "1.0.10";
-      src = fetchHex {
-        pkg = "pkix";
-        version = "1.0.10";
-        sha256 = "sha256-4CFk+DCUyxJMQbGrKJiKYV1Uua3DhXXwDxmll6OsXQ4=";
-      };
-      beamDeps = [ ];
-    };
-    p1_utils = builder {
-      name = "p1_utils";
-      version = "1.0.26";
-      src = fetchHex {
-        pkg = "p1_utils";
-        version = "1.0.26";
-        sha256 = "sha256-0DeejBFWuYvWT4Epwd4CL8yk8v23SGznO/DtLDN2sEw=";
-      };
-      beamDeps = [ ];
-    };
-    p1_pgsql = builder {
-      name = "p1_pgsql";
-      version = "1.1.27";
-      src = fetchHex {
-        pkg = "p1_pgsql";
-        version = "1.1.27";
-        sha256 = "sha256-jk0adgLLaHgOVdidxamy4arKP08e49GiXy+MPSNk/7k=";
-      };
-      beamDeps = [ xmpp ];
-    };
-    p1_oauth2 = builder {
-      name = "p1_oauth2";
-      version = "0.6.14";
-      src = fetchHex {
-        pkg = "p1_oauth2";
-        version = "0.6.14";
-        sha256 = "sha256-H9OsR05Dci2dWofG34029pjth697uBy7tmNhRR2Zro8=";
-      };
-      beamDeps = [ ];
-    };
-    p1_mysql = builder {
-      name = "p1_mysql";
-      version = "1.0.24";
-      src = fetchHex {
-        pkg = "p1_mysql";
-        version = "1.0.24";
-        sha256 = "sha256-8FiGX2Qlf1B6LGpa/zabE3XbyzCz1CWNrU8bPq/7ZV8=";
-      };
-      beamDeps = [ ];
-    };
-    p1_acme = builder {
-      name = "p1_acme";
-      version = "1.0.23";
-      src = fetchHex {
-        pkg = "p1_acme";
-        version = "1.0.23";
-        sha256 = "sha256-jOGW8m49IuoQt4CRIpUEZYeMEn+Adn4yUgeu1+jQ3Vk=";
-      };
-      beamDeps = [ base64url idna jiffy jose yconf ];
-    };
-    mqtree = builder {
-      name = "mqtree";
-      version = "1.0.17";
-      src = fetchHex {
-        pkg = "mqtree";
-        version = "1.0.17";
-        sha256 = "sha256-X+i3z4+8R4PQ/OuUZUrCu/MkKljNA5fSSd7YrgIb4qM=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-    luerl = builder {
-      name = "luerl";
-      version = "1.2.0";
-      src = fetchHex {
-        pkg = "luerl";
-        version = "1.2.0";
-        sha256 = "sha256-nK/U9glP8PWp0nj9gdYNPgJsggvftsrNSxvZCfIbUl0=";
-      };
-      beamDeps = [ ];
-    };
-    jose = builder {
-      name = "jose";
-      version = "1.11.10";
-      src = fetchHex {
-        pkg = "jose";
-        version = "1.11.10";
-        sha256 = "sha256-DWzTb/i6F02ykUj8EStYQhhraKkM6fwrPsOv52WT5hQ=";
-      };
-      beamDeps = [ ];
-    };
-    idna = builder {
-      name = "idna";
-      version = "6.1.1";
-      src = fetchHex {
-        pkg = "idna";
-        version = "6.1.1";
-        sha256 = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
-      };
-      beamDeps = [ unicode_util_compat ];
-    };
-    fast_yaml = builder {
-      name = "fast_yaml";
-      version = "1.0.37";
-      src = fetchHex {
-        pkg = "fast_yaml";
-        version = "1.0.37";
-        sha256 = "sha256-jehochv34hckFPfTFI7eDzySK0lkVc1iXdXEQpUVp2k=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-    fast_xml = builder {
-      name = "fast_xml";
-      version = "1.1.52";
-      src = fetchHex {
-        pkg = "fast_xml";
-        version = "1.1.52";
-        sha256 = "sha256-eVGSOQ4G0rZQFqaZC7+lcn9KJtKRSAixw8mjLu3NG/0=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-    fast_tls = builder {
-      name = "fast_tls";
-      version = "1.1.21";
-      src = fetchHex {
-        pkg = "fast_tls";
-        version = "1.1.21";
-        sha256 = "sha256-ExVCkTk3Al5IzYCqgfADWWhtVQG3ViHnICaoe1IpUFs=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-    ezlib = builder {
-      name = "ezlib";
-      version = "1.0.13";
-      src = fetchHex {
-        pkg = "ezlib";
-        version = "1.0.13";
-        sha256 = "sha256-nuYqs/jtVaD9EalWn8uORYaD+VV1QXJyGSsGnwkqv7s=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-    esip = builder {
-      name = "esip";
-      version = "1.0.54";
-      src = fetchHex {
-        pkg = "esip";
-        version = "1.0.54";
-        sha256 = "sha256-gYevgZ1yWc2t2vaXJsI572BMmwsCmKXy0+aHv14iN+4=";
-      };
-      beamDeps = [ fast_tls p1_utils stun ];
-    };
-    eredis = builder {
-      name = "eredis";
-      version = "1.2.0";
-      src = fetchHex {
-        pkg = "eredis";
-        version = "1.2.0";
-        sha256 = "sha256-2bWr7ywsirqPMqoBggPgs9yLEVd3OyVKsdTCACMX8eE=";
-      };
-      beamDeps = [ ];
-    };
-    epam = builder {
-      name = "epam";
-      version = "1.0.14";
-      src = fetchHex {
-        pkg = "epam";
-        version = "1.0.14";
-        sha256 = "sha256-LzRJ5yiFpypsKoQ/VhrdD8L3DXoh9hRWkwpUdHPU2Yk=";
-      };
-      beamDeps = [ ];
-    };
-    eimp = builder {
-      name = "eimp";
-      version = "1.0.23";
-      src = fetchHex {
-        pkg = "eimp";
-        version = "1.0.23";
-        sha256 = "sha256-kHx4ACPLKJPk/Evb5qTwLDVZE4Yqxn8OzCZgXoFrYoo=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-    cache_tab = builder {
-      name = "cache_tab";
-      version = "1.0.31";
-      src = fetchHex {
-        pkg = "cache_tab";
-        version = "1.0.31";
-        sha256 = "sha256-hYK2CkoJskfvhjVbqeB/zp4R7cA0WndckXH5cccrY1E=";
-      };
-      beamDeps = [ p1_utils ];
-    };
-  };
-in self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a83767058ee7..a27a96cc5e8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24193,8 +24193,6 @@ with pkgs;
   etcd_3_4 = callPackage ../servers/etcd/3.4.nix { };
   etcd_3_5 = callPackage ../servers/etcd/3.5 { };
 
-  ejabberd = callPackage ../servers/xmpp/ejabberd { };
-
   exhaustive = callPackage ../development/tools/exhaustive { };
 
   hyp = callPackage ../servers/http/hyp { };
