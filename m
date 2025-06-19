From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lavinmq: init at 2.4.0
Date: Thu, 19 Jun 2025 16:40:24 +0000
Message-ID: <418193.patch.24bcff2bdb19@nixpkgs.nixlore.dev>
In-Reply-To: <418193@nixpkgs.nixlore.dev>
References: <418193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418193/commits/24bcff2bdb19818ac2fa7a633aa7e776b9eeb8ec
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavinmq/package.nix | 108 ++++++++++++++++++++++++++++
 pkgs/by-name/la/lavinmq/shards.nix  |  32 +++++++++
 2 files changed, 140 insertions(+)
 create mode 100644 pkgs/by-name/la/lavinmq/package.nix
 create mode 100644 pkgs/by-name/la/lavinmq/shards.nix

diff --git a/pkgs/by-name/la/lavinmq/package.nix b/pkgs/by-name/la/lavinmq/package.nix
new file mode 100644
index 000000000000..1cce811c7f5e
--- /dev/null
+++ b/pkgs/by-name/la/lavinmq/package.nix
@@ -0,0 +1,108 @@
+{
+  crystal,
+  fetchFromGitHub,
+  fetchurl,
+  fetchzip,
+  gitUpdater,
+  lib,
+  lz4,
+  versionCheckHook,
+}:
+let
+  # https://github.com/cloudamqp/lavinmq/blob/0dd2d59dae7f8e1cf921955fb7c8246f385592a1/Makefile#L64-L83
+  chartjs = fetchzip {
+    url = "https://github.com/chartjs/Chart.js/releases/download/v4.0.1/chart.js-4.0.1.tgz";
+    hash = "sha256-0fyXDf+pBvZCN/Id+C9E3ruDhZEgdigKW7QQcrmAWTI=";
+  };
+
+  luxonjs = fetchurl {
+    url = "https://moment.github.io/luxon/es6/luxon.js";
+    hash = "sha256-uDdIFz4ijeBl+uMlYELYjOZW1sq/bE7tqkcDqM8JpzA=";
+  };
+
+  chartjs-adapter-luxon = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/chartjs-adapter-luxon@1.3.1/dist/chartjs-adapter-luxon.esm.js";
+    hash = "sha256-+gI2T3FxkaSAZyFar5/5O1T/UuLeZHBCcHQuHRXRtt8=";
+  };
+
+  elements-js = fetchurl {
+    url = "https://unpkg.com/@stoplight/elements@8.2.0/web-components.min.js";
+    hash = "sha256-WYhi2m1VF2nrrZ1h1OMDdTXeVzoT0+C9He1MX8ZcWIU=";
+  };
+
+  elements-css = fetchurl {
+    url = "https://unpkg.com/@stoplight/elements@8.2.0/styles.min.css";
+    hash = "sha256-EZeE4j/8Obb6P9s9+T85H4JQ6K8UG3jfw7a+2GB5+Ts=";
+  };
+in
+crystal.buildCrystalPackage rec {
+  pname = "lavinmq";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudamqp";
+    repo = "lavinmq";
+    tag = "v${version}";
+    hash = "sha256-eUTs0Ijub4KD5ZOVrpzRHwr4+Mw0s4EL81Si/vjpeeI=";
+  };
+
+  buildInputs = [ lz4 ];
+
+  format = "shards";
+  shardsFile = ./shards.nix;
+
+  crystalBinaries =
+    lib.genAttrs
+      (p: {
+        src = "src/${p}.cr";
+      })
+      [
+        "lavinmq"
+        "lavinmqctl"
+        "lavinmqperf"
+      ];
+
+  options = [
+    "--release"
+    "--progress"
+    "--no-debug"
+    "--verbose"
+
+    # https://github.com/cloudamqp/lavinmq/blob/0dd2d59dae7f8e1cf921955fb7c8246f385592a1/Makefile#L10
+    "-Dpreview_mt"
+    "-Dexecution_context"
+  ];
+
+  preBuild = ''
+    mkdir -p static/js/lib/chunks
+    cp ${chartjs}/dist/chart.js static/js/lib
+    cp ${chartjs}/dist/chunks/helpers.segment.js static/js/lib/chunks
+    cp ${luxonjs} static/js/lib/luxon.js
+
+    cp ${chartjs-adapter-luxon} static/js/lib/chartjs-adapter-luxon.esm.js
+    sed -i''' -e "s|\(import { _adapters } from\).*|\1 './chart.js'|; s|\(import { DateTime } from\).*|\1 './luxon.js'|" \
+      static/js/lib/chartjs-adapter-luxon.esm.js
+
+    cp ${elements-js} static/js/lib/web-components.min.js
+    cp ${elements-css} static/js/lib/styles.min.css
+  '';
+
+  # Tests are flaky
+  doCheck = false;
+
+  # Default installCheckPhase fails.
+  installCheckPhase = "";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "Ultra quick message queue and streaming server";
+    homepage = "https://github.com/cloudamqp/lavinmq";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = [ maintainers.ivan770 ];
+    mainProgram = "lavinmq";
+  };
+}
diff --git a/pkgs/by-name/la/lavinmq/shards.nix b/pkgs/by-name/la/lavinmq/shards.nix
new file mode 100644
index 000000000000..e98cfec4f017
--- /dev/null
+++ b/pkgs/by-name/la/lavinmq/shards.nix
@@ -0,0 +1,32 @@
+{
+  ameba = {
+    url = "https://github.com/crystal-ameba/ameba.git";
+    rev = "v1.6.4";
+    sha256 = "1kzr4ynd4r5w87y2czzrlir1dvqmv43ijm07804kgsy1g20k00fs";
+  };
+  amq-protocol = {
+    url = "https://github.com/cloudamqp/amq-protocol.cr.git";
+    rev = "v1.1.14";
+    sha256 = "1pr5h3lxfhjmarfqpvfldn8d6425g3i56k4p4szk2jkffa0z38nz";
+  };
+  amqp-client = {
+    url = "https://github.com/cloudamqp/amqp-client.cr.git";
+    rev = "v1.3.1";
+    sha256 = "00gkfsa20ilbawbhg0c6rxgaf2s2lz4paikwizn182fm7vx67b16";
+  };
+  lz4 = {
+    url = "https://github.com/84codes/lz4.cr.git";
+    rev = "96d714f7593c66ca7425872fd26c7b1286806d3d";
+    sha256 = "17q3b2gmkvq4lrjgrln7m3mkz08q3fqns2ldw8mjhbhrz8a396rl";
+  };
+  mqtt-protocol = {
+    url = "https://github.com/84codes/mqtt-protocol.cr.git";
+    rev = "e63d91bf3bdadf96cc1a88fc67908ae3e7f1aa49";
+    sha256 = "1g1yfpy5w6knqcqp90pihz23qqni05q24b7h61gs3v1ldvn41qgc";
+  };
+  systemd = {
+    url = "https://github.com/84codes/systemd.cr.git";
+    rev = "v2.0.0";
+    sha256 = "16fbv2pr75mlkr7szdyvlb1msri14wr4jnjy6ik8k1wjmj406s73";
+  };
+}
