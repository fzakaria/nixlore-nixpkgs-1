From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-reporter: migrate to buildGoModule
Date: Sun, 09 Jun 2024 19:51:14 +0000
Message-ID: <318613.patch.1ddd2fa94503@nixpkgs.nixlore.dev>
In-Reply-To: <318613@nixpkgs.nixlore.dev>
References: <318613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318613/commits/1ddd2fa945038f6de1ff75951b471a5330f7e004
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
---
 .../services/monitoring/grafana-reporter.nix  |  2 +-
 pkgs/by-name/gr/grafana-reporter/package.nix  | 41 +++++++++++++++++++
 .../monitoring/grafana-reporter/default.nix   | 33 ---------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 43 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/gr/grafana-reporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/grafana-reporter/default.nix

diff --git a/nixos/modules/services/monitoring/grafana-reporter.nix b/nixos/modules/services/monitoring/grafana-reporter.nix
index 340ab7abd19b..528041cab37a 100644
--- a/nixos/modules/services/monitoring/grafana-reporter.nix
+++ b/nixos/modules/services/monitoring/grafana-reporter.nix
@@ -60,7 +60,7 @@ in {
           "-templates ${cfg.templateDir}"
         ];
       in {
-        ExecStart = "${pkgs.grafana_reporter}/bin/grafana-reporter ${args}";
+        ExecStart = "${pkgs.grafana-reporter}/bin/grafana-reporter ${args}";
       };
     };
   };
diff --git a/pkgs/by-name/gr/grafana-reporter/package.nix b/pkgs/by-name/gr/grafana-reporter/package.nix
new file mode 100644
index 000000000000..309ce2ecba03
--- /dev/null
+++ b/pkgs/by-name/gr/grafana-reporter/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, tetex
+, makeWrapper
+}:
+buildGoModule rec {
+  pname = "reporter";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "IzakMarais";
+    repo = "reporter";
+    sha256 = "sha256-lsraJwx56I2Gn8CePWUlQu1qdMp78P4xwPzLxetYUcw=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  vendorHash = null;
+
+  postPatch = ''
+    go mod init github.com/IzakMarais/reporter
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/grafana-reporter \
+      --prefix PATH : ${lib.makeBinPath [ tetex ]}
+  '';
+
+  # Testing library used had a breaking API change and upstream didn't adapt.
+  doCheck = false;
+
+  meta = {
+    description = "PDF report generator from a Grafana dashboard";
+    mainProgram = "grafana-reporter";
+    homepage = "https://github.com/IzakMarais/reporter";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.disassembler ];
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana-reporter/default.nix b/pkgs/servers/monitoring/grafana-reporter/default.nix
deleted file mode 100644
index 1b4d0d04fa30..000000000000
--- a/pkgs/servers/monitoring/grafana-reporter/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, buildGoPackage, fetchFromGitHub, tetex, makeWrapper }:
-
-with lib;
-
-buildGoPackage rec {
-  pname = "reporter";
-  version = "2.3.1";
-  rev = "v${version}";
-
-  goPackagePath = "github.com/IzakMarais/reporter";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "IzakMarais";
-    repo = "reporter";
-    sha256 = "sha256-lsraJwx56I2Gn8CePWUlQu1qdMp78P4xwPzLxetYUcw=";
-  };
-
-  postInstall = ''
-    wrapProgram $out/bin/grafana-reporter \
-      --prefix PATH : ${makeBinPath [ tetex ]}
-  '';
-
-  meta = {
-    description = "PDF report generator from a Grafana dashboard";
-    mainProgram = "grafana-reporter";
-    homepage = "https://github.com/IzakMarais/reporter";
-    license = licenses.mit;
-    maintainers = with maintainers; [ disassembler ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0d897aeb2fbf..c52544e37d91 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -512,6 +512,7 @@ mapAliases ({
   grab-site = throw "grab-site has been removed because it's unmaintained and broken"; # Added 2023-11-12
   gradle_4 = throw "gradle_4 has been removed because it's no longer being updated"; # Added 2023-01-17
   gradle_5 = throw "gradle_5 has been removed because it's no longer being updated"; # Added 2023-01-17
+  grafana_reporter = grafana-reporter; # Added 2024-06-09
   gr-ais = throw "'gr-ais' has been renamed to/replaced by 'gnuradio3_7.pkgs.ais'"; # Converted to throw 2023-09-10
   graylog = throw "graylog is now available in versions 3.3 up to 5.0. Please mind the upgrade path and choose the appropriate version. Direct upgrading from 3.3 to 4.3 or above is not supported"; # Added 2023-04-24
   graylog-3_3 = throw "graylog 3.x is EOL. Please consider downgrading nixpkgs if you need an upgrade from 3.x to latest series."; # Added 2023-10-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfafa2ffcc0c..bfa1578df08d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25674,8 +25674,6 @@ with pkgs;
 
   phlare = callPackage ../servers/monitoring/phlare { };
 
-  grafana_reporter = callPackage ../servers/monitoring/grafana-reporter { };
-
   grafana-image-renderer = callPackage ../servers/monitoring/grafana-image-renderer { };
 
   grafana-dash-n-grab = callPackage ../servers/monitoring/grafana-dash-n-grab { };
