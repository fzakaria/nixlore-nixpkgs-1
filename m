From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] janus-gateway: move to by-name
Date: Sun, 20 Oct 2024 22:13:50 +0000
Message-ID: <350103.patch.ff111f8105bf@nixpkgs.nixlore.dev>
In-Reply-To: <350103@nixpkgs.nixlore.dev>
References: <350103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350103/commits/ff111f8105bf28d23615ee8bcf42b420553a5b6e
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/janus-gateway/package.nix | 109 ++++++++++++++++++++++
 pkgs/servers/janus-gateway/default.nix    | 109 ----------------------
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 109 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/ja/janus-gateway/package.nix
 delete mode 100644 pkgs/servers/janus-gateway/default.nix

diff --git a/pkgs/by-name/ja/janus-gateway/package.nix b/pkgs/by-name/ja/janus-gateway/package.nix
new file mode 100644
index 000000000000..f757429fbca1
--- /dev/null
+++ b/pkgs/by-name/ja/janus-gateway/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  gengetopt,
+  glib,
+  libconfig,
+  libnice,
+  jansson,
+  boringssl,
+  zlib,
+  srtp,
+  libuv,
+  libmicrohttpd,
+  curl,
+  libwebsockets,
+  sofia_sip,
+  libogg,
+  libopus,
+  usrsctp,
+  ffmpeg,
+}:
+
+let
+  libwebsockets_janus = libwebsockets.overrideAttrs (_: {
+    configureFlags = [
+      "-DLWS_MAX_SMP=1"
+      "-DLWS_WITHOUT_EXTENSIONS=0"
+    ];
+  });
+in
+
+stdenv.mkDerivation rec {
+  pname = "janus-gateway";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "meetecho";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-3o9XxxTlWppq1mFgIUjstUFz6bT44mvBJa4FBgcc4Pc=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gengetopt
+  ];
+
+  buildInputs = [
+    glib
+    libconfig
+    libnice
+    jansson
+    boringssl
+    zlib
+    srtp
+    libuv
+    libmicrohttpd
+    curl
+    libwebsockets_janus
+    sofia_sip
+    libogg
+    libopus
+    usrsctp
+    ffmpeg
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--enable-boringssl=${lib.getDev boringssl}"
+    "--enable-libsrtp2"
+    "--enable-turn-rest-api"
+    "--enable-json-logger"
+    "--enable-gelf-event-handler"
+    "--enable-post-processing"
+  ];
+
+  makeFlags = [
+    "BORINGSSL_LIBS=-L${lib.getLib boringssl}/lib"
+    # Linking with CXX because boringssl static libraries depend on C++ stdlib.
+    # Upstream issue: https://www.github.com/meetecho/janus-gateway/issues/3456
+    "CCLD=${stdenv.cc.targetPrefix}c++"
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  postInstall = ''
+    moveToOutput share/janus "$doc"
+    moveToOutput etc "$doc"
+  '';
+
+  meta = with lib; {
+    description = "General purpose WebRTC server";
+    homepage = "https://janus.conf.meetecho.com/";
+    changelog = "https://github.com/meetecho/janus-gateway/blob/v${version}/CHANGELOG.md";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ fpletz ];
+  };
+}
diff --git a/pkgs/servers/janus-gateway/default.nix b/pkgs/servers/janus-gateway/default.nix
deleted file mode 100644
index f757429fbca1..000000000000
--- a/pkgs/servers/janus-gateway/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  gengetopt,
-  glib,
-  libconfig,
-  libnice,
-  jansson,
-  boringssl,
-  zlib,
-  srtp,
-  libuv,
-  libmicrohttpd,
-  curl,
-  libwebsockets,
-  sofia_sip,
-  libogg,
-  libopus,
-  usrsctp,
-  ffmpeg,
-}:
-
-let
-  libwebsockets_janus = libwebsockets.overrideAttrs (_: {
-    configureFlags = [
-      "-DLWS_MAX_SMP=1"
-      "-DLWS_WITHOUT_EXTENSIONS=0"
-    ];
-  });
-in
-
-stdenv.mkDerivation rec {
-  pname = "janus-gateway";
-  version = "1.2.3";
-
-  src = fetchFromGitHub {
-    owner = "meetecho";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-3o9XxxTlWppq1mFgIUjstUFz6bT44mvBJa4FBgcc4Pc=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    gengetopt
-  ];
-
-  buildInputs = [
-    glib
-    libconfig
-    libnice
-    jansson
-    boringssl
-    zlib
-    srtp
-    libuv
-    libmicrohttpd
-    curl
-    libwebsockets_janus
-    sofia_sip
-    libogg
-    libopus
-    usrsctp
-    ffmpeg
-  ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--enable-boringssl=${lib.getDev boringssl}"
-    "--enable-libsrtp2"
-    "--enable-turn-rest-api"
-    "--enable-json-logger"
-    "--enable-gelf-event-handler"
-    "--enable-post-processing"
-  ];
-
-  makeFlags = [
-    "BORINGSSL_LIBS=-L${lib.getLib boringssl}/lib"
-    # Linking with CXX because boringssl static libraries depend on C++ stdlib.
-    # Upstream issue: https://www.github.com/meetecho/janus-gateway/issues/3456
-    "CCLD=${stdenv.cc.targetPrefix}c++"
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-    "man"
-  ];
-
-  postInstall = ''
-    moveToOutput share/janus "$doc"
-    moveToOutput etc "$doc"
-  '';
-
-  meta = with lib; {
-    description = "General purpose WebRTC server";
-    homepage = "https://janus.conf.meetecho.com/";
-    changelog = "https://github.com/meetecho/janus-gateway/blob/v${version}/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ fpletz ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5cb22997c57..ab4ea015106b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24362,8 +24362,6 @@ with pkgs;
 
   ircdHybrid = callPackage ../servers/irc/ircd-hybrid { };
 
-  janus-gateway = callPackage ../servers/janus-gateway { };
-
   janusgraph = callPackage ../servers/nosql/janusgraph { };
 
   jboss = callPackage ../servers/http/jboss { };
