From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cuetsy: init at 0.1.11
Date: Sat, 07 Sep 2024 00:04:12 +0000
Message-ID: <340223.patch.5b30d122e923@nixpkgs.nixlore.dev>
In-Reply-To: <340223@nixpkgs.nixlore.dev>
References: <340223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340223/commits/5b30d122e923da98d5d131e2ec9d9a3b20b034e8
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cuetsy/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuetsy/package.nix

diff --git a/pkgs/by-name/cu/cuetsy/package.nix b/pkgs/by-name/cu/cuetsy/package.nix
new file mode 100644
index 000000000000..76af9e48e1e0
--- /dev/null
+++ b/pkgs/by-name/cu/cuetsy/package.nix
@@ -0,0 +1,27 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "cuetsy";
+  version = "0.1.11";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "cuetsy";
+    rev = "v${version}";
+    hash = "sha256-dirzVR4j5K1+EHbeRi4rHwRxkyveySoM7qJzvOlGp+0=";
+  };
+
+  vendorHash = "sha256-CDa7ZfbVQOIt24VZTy4j0Dn24nolmYa0h9zgrJ3QTeY=";
+
+  meta = with lib; {
+    description = "Experimental CUE->TypeScript exporter";
+    homepage = "https://github.com/grafana/cuetsy";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bryanhonof ];
+    mainProgram = "cuetsy";
+  };
+}
