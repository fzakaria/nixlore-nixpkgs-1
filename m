From: "Jennifer Graul" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-aruba-exporter: init at unstable-2023-01-18
Date: Sun, 17 Nov 2024 22:54:48 +0000
Message-ID: <356827.patch.c8145a308cf9@nixpkgs.nixlore.dev>
In-Reply-To: <356827@nixpkgs.nixlore.dev>
References: <356827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356827/commits/c8145a308cf97a2d890a0062f3273b9988127bd7
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-aruba-exporter/package.nix  | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-aruba-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-aruba-exporter/package.nix b/pkgs/by-name/pr/prometheus-aruba-exporter/package.nix
new file mode 100644
index 000000000000..efdcd978d4ea
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-aruba-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "prometheus-aruba-exporter";
+  version = "unstable-2023-01-18";
+
+  src = fetchFromGitHub {
+    owner = "slashdoom";
+    repo = "aruba_exporter";
+    rev = "ca30cd687f949c9b0ac4e451c17583e6a9eb835a";
+    sha256 = "sha256-U4J+j3AGNwniA+YmeWopAus/pxQIe6WIZWQJgO/0uJE=";
+  };
+
+  vendorHash = "sha256-1XYwrajzKoWOPg4aKE5rJVjWZ9RWBKD/kANOZHtWJCk=";
+
+  meta = {
+    description = "Prometheus exporter for metrics from Aruba devices including ArubaSwitchOS, ArubaOS-CX, ArubaOS (Instant AP and controllers/gateways)";
+    mainProgram = "aruba_exporter";
+    homepage = "https://github.com/slashdoom/aruba_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ netali ];
+  };
+}
