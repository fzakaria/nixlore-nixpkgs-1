From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owntone: init at 28.11
Date: Sun, 09 Feb 2025 19:16:50 +0000
Message-ID: <380701.patch.5501f91084e2@nixpkgs.nixlore.dev>
In-Reply-To: <380701@nixpkgs.nixlore.dev>
References: <380701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380701/commits/5501f91084e2a756734ae32b99fe6ff8eae90fdb
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owntone/package.nix | 101 ++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/ow/owntone/package.nix

diff --git a/pkgs/by-name/ow/owntone/package.nix b/pkgs/by-name/ow/owntone/package.nix
new file mode 100644
index 000000000000..5246cd9814b2
--- /dev/null
+++ b/pkgs/by-name/ow/owntone/package.nix
@@ -0,0 +1,101 @@
+{
+  config,
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  autoreconfHook,
+  fetchFromGitHub,
+  nix-update-script,
+
+  chromecastSupport ? config.chromecast or stdenv.hostPlatform.isLinux,
+  pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+
+  avahi,
+  curl,
+  bison,
+  ffmpeg,
+  flex,
+  gettext,
+  gnutls,
+  gperf,
+  json_c,
+  libconfuse,
+  libevent,
+  libgcrypt,
+  libgpg-error,
+  libplist,
+  libpulseaudio,
+  libsodium,
+  libtool,
+  libunistring,
+  libwebsockets,
+  libxml2,
+  pkg-config,
+  protobufc,
+  sqlite,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "28.11";
+  pname = "owntone";
+
+  src = fetchFromGitHub {
+    owner = "owntone";
+    repo = "owntone-server";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-lUelBZy7kAJ9tkvVbmxfXHiANJvhrnQydZkWiuoYTNU=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    autoreconfHook
+    bison
+    flex
+    libtool
+    gperf
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      avahi
+      curl
+      ffmpeg
+      gettext
+      json_c
+      libconfuse
+      libevent
+      libgcrypt
+      libgpg-error
+      libplist
+      libsodium
+      libunistring
+      libwebsockets
+      libxml2
+      protobufc
+      sqlite
+      zlib
+    ]
+    ++ lib.optionals chromecastSupport [ gnutls ]
+    ++ lib.optionals pulseSupport [ libpulseaudio ];
+
+  configureFlags =
+    lib.optionals chromecastSupport [ "--enable-chromecast" ]
+    ++ lib.optionals pulseSupport [ "--with-pulseaudio" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Media server to stream audio to AirPlay and Chromecast receivers";
+    homepage = "https://github.com/owntone/owntone-server";
+    downloadPage = "https://github.com/owntone/owntone-server/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/owntone/owntone-server/releases/tag/${finalAttrs.version}";
+    mainProgram = "owntone";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      hensoko
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
