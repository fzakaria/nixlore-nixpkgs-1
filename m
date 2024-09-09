From: "Callum Leslie" <git@cleslie.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opnsense-exporter: init at 0.0.5
Date: Mon, 09 Sep 2024 12:03:42 +0000
Message-ID: <340758.patch.5bcd45bd1537@nixpkgs.nixlore.dev>
In-Reply-To: <340758@nixpkgs.nixlore.dev>
References: <340758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340758/commits/5bcd45bd1537bf8fb68ebfbb0bc05469911960e7
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opnsense-exporter/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/op/opnsense-exporter/package.nix

diff --git a/pkgs/by-name/op/opnsense-exporter/package.nix b/pkgs/by-name/op/opnsense-exporter/package.nix
new file mode 100644
index 000000000000..15535222328c
--- /dev/null
+++ b/pkgs/by-name/op/opnsense-exporter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "opnsense-exporter";
+  version = "0.0.5";
+
+  src = fetchFromGitHub {
+    owner = "AthennaMind";
+    repo = "opnsense-exporter";
+    rev = "v${version}";
+    hash = "sha256-r8Hagn8WbQxUaIjWfXSQ4VIjAtGxOwr+g6kalalf6oQ=";
+  };
+
+  vendorHash = null;
+
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  tags = [
+    "osuergo"
+    "netgo"
+  ];
+
+  meta = {
+    description = "OPNsense Exporter for Prometheus";
+    homepage = "https://github.com/AthennaMind/opnsense-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ callumio ];
+    mainProgram = "opnsense-exporter";
+  };
+}
