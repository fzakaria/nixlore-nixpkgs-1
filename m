From: "Underknowledge" <Wagner.beccard+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] Create redfish.nix
Date: Wed, 21 Aug 2024 12:50:09 +0000
Message-ID: <336321.patch.6b223d15c2ad@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/6b223d15c2ad87280ad5148d8d0507121830d6ac
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/monitoring/prometheus/redfish.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/redfish.nix

diff --git a/pkgs/servers/monitoring/prometheus/redfish.nix b/pkgs/servers/monitoring/prometheus/redfish.nix
new file mode 100644
index 000000000000..6fbc010f3bb8
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/redfish.nix
@@ -0,0 +1,34 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "redfish-exporter";
+  version = "0.11.0"; 
+
+  src = fetchFromGitHub {
+    owner = "jenningsloy318";
+    repo = "redfish_exporter";
+    rev = "d388474c4024d09df0f3ab0290068e9072a7cf21";
+    hash = "sha256-TkbME8rdmDvxzpK3KKk4XKS35oVGWaDVBzqiAjx+6sA==";
+  };
+
+  vendorHash = "sha256-M/5n6LFX8T0BCbM/TdA1qJN/3lNXLi/ZVlWucenp0yk=";
+  
+  ldflags = [
+    "-X 'main.Version=${version}'"
+    "-X 'main.BuildRevision=${src.rev}'"
+    "-X 'main.BuildBranch=master'"
+  ];
+
+  # Todo?
+  #   passthru.tests = { inherit (nixosTests.prometheus-exporters) redfish; };
+  # https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/prometheus-exporters.nix
+
+  meta = with lib; {
+    description = "Prometheus exporter for Redfish metrics";
+    mainProgram = "redfish_exporter";
+    homepage = "https://github.com/jenningsloy318/redfish_exporter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ Underknowledge ];
+    platforms = platforms.linux;
+  };
+}
