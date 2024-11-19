From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] opentelemetry-collector-builder: move to the package set
Date: Tue, 19 Nov 2024 20:59:15 +0000
Message-ID: <357386.patch.1f62f5853591@nixpkgs.nixlore.dev>
In-Reply-To: <357386@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386/commits/1f62f5853591f4586e4edcabc9648bcde1f1525e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the package versions are best kept in sync, move it close to the
other opentelemetry-collector packages.
---
 .../package.nix                               | 47 -------------------
 .../misc/opentelemetry-collector/builder.nix  | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 49 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/op/opentelemetry-collector-builder/package.nix
 create mode 100644 pkgs/tools/misc/opentelemetry-collector/builder.nix

diff --git a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
deleted file mode 100644
index 1a9eb128bcf7..000000000000
--- a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-buildGoModule rec {
-  pname = "ocb";
-  # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
-  # whenever that version changes.
-  version = "0.114.0";
-
-  src = fetchFromGitHub {
-    owner = "open-telemetry";
-    repo = "opentelemetry-collector";
-    rev = "cmd/builder/v${version}";
-    hash = "sha256-zy+TWjh7janUhpxO9fOC8C9vz/tI0mbAyEsCo9zZ1j4=";
-  };
-
-  sourceRoot = "${src.name}/cmd/builder";
-  vendorHash = "sha256-dLNs9Vgn6f10hl5XuPzzE4eFNfvELWSKGsd7FbSiHkU=";
-
-  CGO_ENABLED = 0;
-  ldflags = [
-    "-s"
-    "-w"
-    "-X go.opentelemetry.io/collector/cmd/builder/internal.version=${version}"
-  ];
-
-  # Some tests download new dependencies for a modified go.mod. Nix doesn't allow network access so skipping.
-  checkFlags = [
-    "-skip TestGenerateAndCompile|TestReplaceStatementsAreComplete|TestVersioning"
-  ];
-
-  # Rename to ocb (it's generated as "builder")
-  postInstall = ''
-    mv $out/bin/builder $out/bin/ocb
-  '';
-
-  meta = {
-    description = "OpenTelemetry Collector";
-    homepage = "https://github.com/open-telemetry/opentelemetry-collector.git";
-    changelog = "https://github.com/open-telemetry/opentelemetry-collector/blob/${src.rev}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ davsanchez ];
-    mainProgram = "ocb";
-  };
-}
diff --git a/pkgs/tools/misc/opentelemetry-collector/builder.nix b/pkgs/tools/misc/opentelemetry-collector/builder.nix
new file mode 100644
index 000000000000..1a9eb128bcf7
--- /dev/null
+++ b/pkgs/tools/misc/opentelemetry-collector/builder.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "ocb";
+  # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
+  # whenever that version changes.
+  version = "0.114.0";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-collector";
+    rev = "cmd/builder/v${version}";
+    hash = "sha256-zy+TWjh7janUhpxO9fOC8C9vz/tI0mbAyEsCo9zZ1j4=";
+  };
+
+  sourceRoot = "${src.name}/cmd/builder";
+  vendorHash = "sha256-dLNs9Vgn6f10hl5XuPzzE4eFNfvELWSKGsd7FbSiHkU=";
+
+  CGO_ENABLED = 0;
+  ldflags = [
+    "-s"
+    "-w"
+    "-X go.opentelemetry.io/collector/cmd/builder/internal.version=${version}"
+  ];
+
+  # Some tests download new dependencies for a modified go.mod. Nix doesn't allow network access so skipping.
+  checkFlags = [
+    "-skip TestGenerateAndCompile|TestReplaceStatementsAreComplete|TestVersioning"
+  ];
+
+  # Rename to ocb (it's generated as "builder")
+  postInstall = ''
+    mv $out/bin/builder $out/bin/ocb
+  '';
+
+  meta = {
+    description = "OpenTelemetry Collector";
+    homepage = "https://github.com/open-telemetry/opentelemetry-collector.git";
+    changelog = "https://github.com/open-telemetry/opentelemetry-collector/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ davsanchez ];
+    mainProgram = "ocb";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9ea8c345f99..ea4d3d6fd9b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4794,8 +4794,9 @@ with pkgs;
   update-systemd-resolved = callPackage ../tools/networking/openvpn/update-systemd-resolved.nix { };
 
   opentelemetry-collector = opentelemetry-collector-releases.otelcol;
-  opentelemetry-collector-releases = callPackage ../tools/misc/opentelemetry-collector/releases.nix { };
+  opentelemetry-collector-builder = callPackage ../tools/misc/opentelemetry-collector/builder.nix { };
   opentelemetry-collector-contrib = opentelemetry-collector-releases.otelcol-contrib;
+  opentelemetry-collector-releases = callPackage ../tools/misc/opentelemetry-collector/releases.nix { };
 
   openvswitch-dpdk = callPackage ../by-name/op/openvswitch/package.nix { withDPDK = true; };
 
