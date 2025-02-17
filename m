From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grafana-loki, promtail: move to by-name
Date: Mon, 17 Feb 2025 00:30:34 +0000
Message-ID: <382699.patch.1146c444a9ce@nixpkgs.nixlore.dev>
In-Reply-To: <382699@nixpkgs.nixlore.dev>
References: <382699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382699/commits/1146c444a9ce48358af9351ce925e5a33219a6b6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-loki/package.nix  | 83 +++++++++++++++++++++++
 pkgs/by-name/pr/promtail/package.nix      |  9 +++
 pkgs/servers/monitoring/loki/default.nix  | 70 -------------------
 pkgs/servers/monitoring/loki/promtail.nix |  9 ---
 pkgs/top-level/all-packages.nix           |  3 -
 5 files changed, 92 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/gr/grafana-loki/package.nix
 create mode 100644 pkgs/by-name/pr/promtail/package.nix
 delete mode 100644 pkgs/servers/monitoring/loki/default.nix
 delete mode 100644 pkgs/servers/monitoring/loki/promtail.nix

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
new file mode 100644
index 000000000000..a5f68648c243
--- /dev/null
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  nixosTests,
+  systemd,
+  testers,
+  grafana-loki,
+}:
+
+buildGoModule rec {
+  version = "3.4.0";
+  pname = "grafana-loki";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "loki";
+    rev = "v${version}";
+    hash = "sha256-fFdp2QZQgrLPcgzY833TfGvW7QPR/Omq0wwvcejMXac=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [
+    # TODO split every executable into its own package
+    "cmd/loki"
+    "cmd/loki-canary"
+    "clients/cmd/promtail"
+    "cmd/logcli"
+    "cmd/lokitool"
+  ];
+
+  tags = [ "promtail_journal_enabled" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemd.dev ];
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/promtail \
+      --prefix LD_LIBRARY_PATH : "${lib.getLib systemd}/lib"
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) loki;
+    version = testers.testVersion {
+      command = "loki --version";
+      package = grafana-loki;
+    };
+  };
+
+  ldflags =
+    let
+      t = "github.com/grafana/loki/v3/pkg/util/build";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=${version}"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.Revision=unknown"
+    ];
+
+  meta = with lib; {
+    description = "Like Prometheus, but for logs";
+    mainProgram = "promtail";
+    license = with licenses; [
+      agpl3Only
+      asl20
+    ];
+    homepage = "https://grafana.com/oss/loki/";
+    changelog = "https://github.com/grafana/loki/releases/tag/v${version}";
+    maintainers = with maintainers; [
+      willibutz
+      globin
+      mmahut
+      emilylange
+    ];
+  };
+}
diff --git a/pkgs/by-name/pr/promtail/package.nix b/pkgs/by-name/pr/promtail/package.nix
new file mode 100644
index 000000000000..1058ceed3e48
--- /dev/null
+++ b/pkgs/by-name/pr/promtail/package.nix
@@ -0,0 +1,9 @@
+{ grafana-loki }:
+
+grafana-loki.overrideAttrs (previousAttrs: {
+  pname = "promtail";
+  subPackages = [ "clients/cmd/promtail" ];
+  env = previousAttrs.env or { } // {
+    CGO_ENABLED = 1;
+  };
+})
diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
deleted file mode 100644
index d5434daeef38..000000000000
--- a/pkgs/servers/monitoring/loki/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ stdenv
-, lib
-, buildGoModule
-, fetchFromGitHub
-, makeWrapper
-, nixosTests
-, systemd
-, testers
-, grafana-loki
-}:
-
-buildGoModule rec {
-  version = "3.4.0";
-  pname = "grafana-loki";
-
-  src = fetchFromGitHub {
-    owner = "grafana";
-    repo = "loki";
-    rev = "v${version}";
-    hash = "sha256-fFdp2QZQgrLPcgzY833TfGvW7QPR/Omq0wwvcejMXac=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [
-    # TODO split every executable into its own package
-    "cmd/loki"
-    "cmd/loki-canary"
-    "clients/cmd/promtail"
-    "cmd/logcli"
-    "cmd/lokitool"
-  ];
-
-  tags = ["promtail_journal_enabled"];
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemd.dev ];
-
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/promtail \
-      --prefix LD_LIBRARY_PATH : "${lib.getLib systemd}/lib"
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) loki;
-    version = testers.testVersion {
-      command = "loki --version";
-      package = grafana-loki;
-    };
-  };
-
-  ldflags = let t = "github.com/grafana/loki/v3/pkg/util/build"; in [
-    "-s"
-    "-w"
-    "-X ${t}.Version=${version}"
-    "-X ${t}.BuildUser=nix@nixpkgs"
-    "-X ${t}.BuildDate=unknown"
-    "-X ${t}.Branch=unknown"
-    "-X ${t}.Revision=unknown"
-  ];
-
-  meta = with lib; {
-    description = "Like Prometheus, but for logs";
-    mainProgram = "promtail";
-    license = with licenses; [ agpl3Only asl20 ];
-    homepage = "https://grafana.com/oss/loki/";
-    changelog = "https://github.com/grafana/loki/releases/tag/v${version}";
-    maintainers = with maintainers; [ willibutz globin mmahut emilylange ];
-  };
-}
diff --git a/pkgs/servers/monitoring/loki/promtail.nix b/pkgs/servers/monitoring/loki/promtail.nix
deleted file mode 100644
index 1058ceed3e48..000000000000
--- a/pkgs/servers/monitoring/loki/promtail.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ grafana-loki }:
-
-grafana-loki.overrideAttrs (previousAttrs: {
-  pname = "promtail";
-  subPackages = [ "clients/cmd/promtail" ];
-  env = previousAttrs.env or { } // {
-    CGO_ENABLED = 1;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84e92b4eab81..f9d8d3139c04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11261,9 +11261,6 @@ with pkgs;
   grafana = callPackage ../servers/monitoring/grafana { };
   grafanaPlugins = callPackages ../servers/monitoring/grafana/plugins { };
 
-  grafana-loki = callPackage ../servers/monitoring/loki { };
-  promtail = callPackage ../servers/monitoring/loki/promtail.nix { };
-
   hasura-graphql-engine = haskell.lib.compose.justStaticExecutables haskell.packages.ghc810.graphql-engine;
 
   hasura-cli = callPackage ../servers/hasura/cli.nix { };
