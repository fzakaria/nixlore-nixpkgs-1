From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pleroma: 2.7.0 -> 2.8.0
Date: Thu, 09 Jan 2025 10:00:10 +0000
Message-ID: <372324.patch.66639d6a7e3a@nixpkgs.nixlore.dev>
In-Reply-To: <372324@nixpkgs.nixlore.dev>
References: <372324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372324/commits/66639d6a7e3aafe762551621fbcd84cefe16872c
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://pleroma.social/announcements/2024/12/19/pleroma-release-2.8.0/
---
 pkgs/servers/pleroma/default.nix |  37 ++++++++++-
 pkgs/servers/pleroma/mix.nix     | 106 ++++++++++++++++++++-----------
 2 files changed, 105 insertions(+), 38 deletions(-)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index a21153932c3a..166c9eccb4f0 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -13,19 +13,20 @@
   pkg-config,
   glib,
   darwin,
+  fetchpatch,
   ...
 }:
 
 beamPackages.mixRelease rec {
   pname = "pleroma";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitLab {
     domain = "git.pleroma.social";
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    sha256 = "sha256-2uKVwjxMLC8jyZWW+ltBRNtOR7RaAb8SPO1iV2wyROc=";
+    sha256 = "sha256-8xhBItGl2BvpYB1N1hZbO1xbtYFldUPCiOI4Kvvywaw=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
@@ -33,6 +34,38 @@ beamPackages.mixRelease rec {
   mixNixDeps = import ./mix.nix {
     inherit beamPackages lib;
     overrides = final: prev: {
+      # Upstream is pointing to
+      # https://github.com/feld/phoenix/commits/v1.7.14-websocket-headers/
+      # which is v1.7.14 with an extra patch applied on top.
+      phoenix = beamPackages.buildMix {
+        name = "phoenix";
+        version = "1.7.14-websocket-headers";
+        src = fetchFromGitHub {
+          owner = "phoenixframework";
+          repo = "phoenix";
+          tag = "v1.7.14";
+          hash = "sha256-hb8k0bUl28re1Bv2AIs17VHOP8zIyCfbpaVydu1Dh24=";
+        };
+        patches = [
+          (fetchpatch {
+            name = "0001-Support-passing-through-the-value-of-the-sec-websocket-protocol-header.patch";
+            url = "https://github.com/feld/phoenix/commit/fb6dc76c657422e49600896c64aab4253fceaef6.patch";
+            hash = "sha256-eMla+D3EcVTc1WwlRaKvLPV5eXwGfAgZOxiYlGSkBIQ=";
+          })
+        ];
+        beamDeps = with final; [
+          phoenix_pubsub
+          plug
+          plug_crypto
+          telemetry
+          phoenix_template
+          websock_adapter
+          phoenix_view
+          castore
+          plug_cowboy
+          jason
+        ];
+      };
       # mix2nix does not support git dependencies yet,
       # so we need to add them manually
       captcha = beamPackages.buildMix {
diff --git a/pkgs/servers/pleroma/mix.nix b/pkgs/servers/pleroma/mix.nix
index bc1237791035..4347e45fa236 100644
--- a/pkgs/servers/pleroma/mix.nix
+++ b/pkgs/servers/pleroma/mix.nix
@@ -28,6 +28,22 @@ let
         beamDeps = [ ];
       };
 
+      argon2_elixir = buildMix rec {
+        name = "argon2_elixir";
+        version = "4.0.0";
+
+        src = fetchHex {
+          pkg = "argon2_elixir";
+          version = "${version}";
+          sha256 = "f9da27cf060c9ea61b1bd47837a28d7e48a8f6fa13a745e252556c14f9132c7f";
+        };
+
+        beamDeps = [
+          comeonin
+          elixir_make
+        ];
+      };
+
       bandit = buildMix rec {
         name = "bandit";
         version = "1.5.5";
@@ -164,12 +180,12 @@ let
 
       castore = buildMix rec {
         name = "castore";
-        version = "0.1.22";
+        version = "1.0.8";
 
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "c17576df47eb5aa1ee40cc4134316a99f5cad3e215d5c77b8dd3cfef12a22cac";
+          sha256 = "0b2b66d2ee742cb1d9cb8c8be3b43c3a70ee8651f37b75a8b982e036752983f1";
         };
 
         beamDeps = [ ];
@@ -326,12 +342,12 @@ let
 
       credo = buildMix rec {
         name = "credo";
-        version = "1.7.3";
+        version = "1.7.7";
 
         src = fetchHex {
           pkg = "credo";
           version = "${version}";
-          sha256 = "35ea675a094c934c22fb1dca3696f3c31f2728ae6ef5a53b5d648c11180a4535";
+          sha256 = "8bc87496c9aaacdc3f90f01b7b0582467b69b4bd2441fe8aae3109d843cc2f2e";
         };
 
         beamDeps = [
@@ -705,12 +721,12 @@ let
 
       fast_html = buildMix rec {
         name = "fast_html";
-        version = "2.2.0";
+        version = "2.3.0";
 
         src = fetchHex {
           pkg = "fast_html";
           version = "${version}";
-          sha256 = "064c4f23b4a6168f9187dac8984b056f2c531bb0787f559fd6a8b34b38aefbae";
+          sha256 = "f18e3c7668f82d3ae0b15f48d48feeb257e28aa5ab1b0dbf781c7312e5da029d";
         };
 
         beamDeps = [
@@ -937,12 +953,12 @@ let
 
       jason = buildMix rec {
         name = "jason";
-        version = "1.4.3";
+        version = "1.4.4";
 
         src = fetchHex {
           pkg = "jason";
           version = "${version}";
-          sha256 = "9a90e868927f7c777689baa16d86f4d0e086d968db5c05d917ccff6d443e58a3";
+          sha256 = "c5eb0cab91f094599f94d55bc63409236a8ec69a21a67814529e8d5f6cc90b3b";
         };
 
         beamDeps = [ decimal ];
@@ -1013,6 +1029,19 @@ let
         beamDeps = [ ];
       };
 
+      mail = buildMix rec {
+        name = "mail";
+        version = "0.3.1";
+
+        src = fetchHex {
+          pkg = "mail";
+          version = "${version}";
+          sha256 = "1db701e89865c1d5fa296b2b57b1cd587587cca8d8a1a22892b35ef5a8e352a6";
+        };
+
+        beamDeps = [ ];
+      };
+
       majic = buildMix rec {
         name = "majic";
         version = "1.0.0";
@@ -1166,12 +1195,12 @@ let
 
       mogrify = buildMix rec {
         name = "mogrify";
-        version = "0.8.0";
+        version = "0.9.3";
 
         src = fetchHex {
           pkg = "mogrify";
           version = "${version}";
-          sha256 = "2278d245f07056ea3b586e98801e933695147066fa4cf563f552c1b4f0ff8ad9";
+          sha256 = "0189b1e1de27455f2b9ae8cf88239cefd23d38de9276eb5add7159aea51731e6";
         };
 
         beamDeps = [ ];
@@ -1190,6 +1219,32 @@ let
         beamDeps = [ ];
       };
 
+      mua = buildMix rec {
+        name = "mua";
+        version = "0.2.3";
+
+        src = fetchHex {
+          pkg = "mua";
+          version = "${version}";
+          sha256 = "7fe861a87fcc06a980d3941bbcb2634e5f0f30fd6ad15ef6c0423ff9dc7e46de";
+        };
+
+        beamDeps = [ castore ];
+      };
+
+      multipart = buildMix rec {
+        name = "multipart";
+        version = "0.4.0";
+
+        src = fetchHex {
+          pkg = "multipart";
+          version = "${version}";
+          sha256 = "3c5604bc2fb17b3137e5d2abdf5dacc2647e60c5cc6634b102cf1aef75a06f0a";
+        };
+
+        beamDeps = [ mime ];
+      };
+
       nimble_options = buildMix rec {
         name = "nimble_options";
         version = "1.1.1";
@@ -1231,12 +1286,12 @@ let
 
       oban = buildMix rec {
         name = "oban";
-        version = "2.17.12";
+        version = "2.18.3";
 
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "7a647d6cd6bb300073db17faabce22d80ae135da3baf3180a064fa7c4fa046e3";
+          sha256 = "36ca6ca84ef6518f9c2c759ea88efd438a3c81d667ba23b02b062a0aa785475e";
         };
 
         beamDeps = [
@@ -1322,30 +1377,6 @@ let
         beamDeps = [ comeonin ];
       };
 
-      phoenix = buildMix rec {
-        name = "phoenix";
-        version = "1.7.14";
-
-        src = fetchHex {
-          pkg = "phoenix";
-          version = "${version}";
-          sha256 = "c7859bc56cc5dfef19ecfc240775dae358cbaa530231118a9e014df392ace61a";
-        };
-
-        beamDeps = [
-          castore
-          jason
-          phoenix_pubsub
-          phoenix_template
-          phoenix_view
-          plug
-          plug_cowboy
-          plug_crypto
-          telemetry
-          websock_adapter
-        ];
-      };
-
       phoenix_ecto = buildMix rec {
         name = "phoenix_ecto";
         version = "4.4.3";
@@ -1807,7 +1838,10 @@ let
           gen_smtp
           hackney
           jason
+          mail
           mime
+          mua
+          multipart
           plug
           plug_cowboy
           telemetry
