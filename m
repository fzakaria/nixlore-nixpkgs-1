From: "Curtis John" <admin@curtisrayjohn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-omada-exporter: init at 0.13.1
Date: Wed, 17 Apr 2024 01:32:38 +0000
Message-ID: <304688.patch.8aa766b3e662@nixpkgs.nixlore.dev>
In-Reply-To: <304688@nixpkgs.nixlore.dev>
References: <304688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304688/commits/8aa766b3e662c7bdcfb4cc8612fa2a934d90953f
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: add crutonjohn

prometheus-omada-exporter: initial commit

prometheus-omada-exporter: fix meta lib scoping

prometheus-omada-exporter: fix version formatting

prometheus-omada-exporter: add mainProgram directive

prometheus-omada-exporter: bump version

prometheus-omada-exporter: nixfmt
---
 maintainers/maintainer-list.nix               |  6 +++++
 .../pr/prometheus-omada-exporter/package.nix  | 27 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-omada-exporter/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 12e0a6996dfa..eb50a6a6d754 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4564,6 +4564,12 @@
     name = "Carl Richard Theodor Schneider";
     keys = [ { fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788"; } ];
   };
+  crutonjohn = {
+    email = "crutonjohn+nixos@pm.me";
+    github = "crutonjohn";
+    githubId = 19677342;
+    name = "Curtis John";
+  };
   Cryolitia = {
     name = "Cryolitia PukNgae";
     email = "Cryolitia@gmail.com";
diff --git a/pkgs/by-name/pr/prometheus-omada-exporter/package.nix b/pkgs/by-name/pr/prometheus-omada-exporter/package.nix
new file mode 100644
index 000000000000..bf3d2284746a
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-omada-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "omada-exporter";
+  version = "0.13.1";
+
+  src = fetchFromGitHub {
+    owner = "charlie-haley";
+    repo = "omada_exporter";
+    rev = "v${version}";
+    sha256 = "sha256-zJBwGWY9/DqcK4Oew8DbJ8R/hssVSCIhtqT5MSt4/00=";
+  };
+
+  vendorHash = "sha256-m4zc2/BVvhCuk+WWxBu283qF/kdeRZdYGv3N3zIslgU=";
+
+  meta = {
+    description = "Exporter for metrics from TP-Link Omada SDN Controller";
+    homepage = "https://github.com/charlie-haley/omada_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ crutonjohn ];
+    mainProgram = "omada_exporter";
+  };
+}
