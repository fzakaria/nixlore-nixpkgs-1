From: "Tim Windelschmidt" <tim@monogon.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptrace: init at 1.6.0-rc.3
Date: Fri, 08 Dec 2023 17:24:51 +0000
Message-ID: <272958.patch.47fe267f0690@nixpkgs.nixlore.dev>
In-Reply-To: <272958@nixpkgs.nixlore.dev>
References: <272958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272958/commits/47fe267f0690ab3ae85a181df348935fe9ec0574
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/uptrace/common.nix   | 25 +++++++
 pkgs/servers/monitoring/uptrace/default.nix  | 29 ++++++++
 pkgs/servers/monitoring/uptrace/frontend.nix | 78 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 4 files changed, 134 insertions(+)
 create mode 100644 pkgs/servers/monitoring/uptrace/common.nix
 create mode 100644 pkgs/servers/monitoring/uptrace/default.nix
 create mode 100644 pkgs/servers/monitoring/uptrace/frontend.nix

diff --git a/pkgs/servers/monitoring/uptrace/common.nix b/pkgs/servers/monitoring/uptrace/common.nix
new file mode 100644
index 000000000000..45746746ce85
--- /dev/null
+++ b/pkgs/servers/monitoring/uptrace/common.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub }: rec {
+  name = "uptrace";
+  version = "1.6.0-rc.3";
+
+  src = (fetchFromGitHub {
+    owner = name;
+    repo = name;
+    rev = "v${version}";
+    hash = "sha256-f9Mu/DhcfuZwY4xtdc09zYwHOUoKlPrZckFr7p3b4m8=";
+    fetchSubmodules = true;
+  }).overrideAttrs (_: {
+    GIT_CONFIG_COUNT = 1;
+    GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+    GIT_CONFIG_VALUE_0 = "git@github.com:";
+  });
+
+  pnpmHash = "sha256-x46wV/hbwC8YRQKJZVJ22Mec/6z7Av93jLMTjzntLZg=";
+  vendorHash = "sha256-/3GYxVrJ7F3AN2lGtyh/DZo71R3hd0s3ALm1NTRnStM=";
+
+  meta = with lib; {
+    homepage = "https://uptrace.dev/";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ fionera ];
+  };
+}
diff --git a/pkgs/servers/monitoring/uptrace/default.nix b/pkgs/servers/monitoring/uptrace/default.nix
new file mode 100644
index 000000000000..145275ff081d
--- /dev/null
+++ b/pkgs/servers/monitoring/uptrace/default.nix
@@ -0,0 +1,29 @@
+{ callPackage, buildGoModule, fetchFromGitHub, lib }:
+let
+  common = callPackage ./common.nix { };
+  frontend = callPackage ./frontend.nix { };
+in
+buildGoModule {
+  pname = common.name;
+
+  inherit (common) src version vendorHash;
+
+  preBuild = ''
+    export HOME=$(mktemp -d)
+    cp -R ${frontend}/ vue/dist
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/uptrace/uptrace/pkg/internal/version.Version=${common.version}"
+  ];
+
+  subPackages = [
+    "cmd/uptrace"
+  ];
+
+  meta = common.meta // {
+    description = "Open source APM: OpenTelemetry traces, metrics, and logs";
+  };
+}
diff --git a/pkgs/servers/monitoring/uptrace/frontend.nix b/pkgs/servers/monitoring/uptrace/frontend.nix
new file mode 100644
index 000000000000..ff6ab0302cb7
--- /dev/null
+++ b/pkgs/servers/monitoring/uptrace/frontend.nix
@@ -0,0 +1,78 @@
+{ stdenvNoCC, callPackage, nodejs, jq, moreutils, nodePackages, cacert }:
+let
+  common = callPackage ./common.nix { };
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "${common.name}-frontend";
+  inherit (common) src version;
+
+  sourceRoot = "source/vue";
+
+  pnpm-deps = stdenvNoCC.mkDerivation {
+    pname = "${pname}-pnpm-deps";
+    inherit (common) src version;
+
+    sourceRoot = "source/vue";
+
+    nativeBuildInputs = [
+      jq
+      moreutils
+      nodePackages.pnpm
+      cacert
+    ];
+
+    installPhase = ''
+      export HOME=$(mktemp -d)
+      pnpm config set store-dir $out
+      pnpm install --ignore-scripts
+
+      # Remove timestamp and sort the json files
+      rm -rf $out/v3/tmp
+      for f in $(find $out -name "*.json"); do
+        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
+        jq --sort-keys . $f | sponge $f
+      done
+    '';
+
+    dontFixup = true;
+    outputHashMode = "recursive";
+    outputHash = common.pnpmHash;
+  };
+
+
+  nativeBuildInputs = [
+    nodePackages.pnpm
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$(mktemp -d)
+    pnpm config set store-dir ${pnpm-deps}
+    pnpm install --ignore-scripts --offline
+    chmod -R +w node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm rebuild
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -R ../vue/dist $out
+
+    runHook postInstall
+  '';
+
+  meta = common.meta // {
+    description = "Uptrace frontend";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecc9681d53da..d7c747e85e95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14787,6 +14787,8 @@ with pkgs;
 
   uptime-kuma = callPackage ../servers/monitoring/uptime-kuma { };
 
+  uptrace = callPackage ../servers/monitoring/uptrace { };
+
   vul = callPackage ../applications/misc/vul { };
 
   xar = callPackage ../tools/compression/xar { };
