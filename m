From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plan-exporter: init at 0.0.6
Date: Tue, 11 Mar 2025 09:13:18 +0000
Message-ID: <388935.patch.954d7a973791@nixpkgs.nixlore.dev>
In-Reply-To: <388935@nixpkgs.nixlore.dev>
References: <388935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388935/commits/954d7a973791a419bdd503a1c2f6561a0b2bc8cb
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plan-exporter/package.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/pl/plan-exporter/package.nix

diff --git a/pkgs/by-name/pl/plan-exporter/package.nix b/pkgs/by-name/pl/plan-exporter/package.nix
new file mode 100644
index 000000000000..936ef9107dd8
--- /dev/null
+++ b/pkgs/by-name/pl/plan-exporter/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "plan-exporter";
+  version = "0.0.6";
+  src = fetchFromGitHub {
+    owner = "agneum";
+    repo = "plan-exporter";
+    tag = "v${version}";
+    hash = "sha256-Csp57wmkDA8b05hmKbk1+bGtORFgNls7I01A0irTKao=";
+  };
+  vendorHash = null;
+
+  meta = {
+    description = "Query plan exporter for psql";
+    homepage = "https://github.com/agneum/plan-exporter";
+    changelog = "https://github.com/agneum/plan-exporter/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ autra ];
+  };
+}
