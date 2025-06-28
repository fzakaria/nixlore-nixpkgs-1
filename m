From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memcached-exporter: init at 0.15.3
Date: Sat, 28 Jun 2025 13:06:52 +0000
Message-ID: <420752.patch.55d6bce7d86e@nixpkgs.nixlore.dev>
In-Reply-To: <420752@nixpkgs.nixlore.dev>
References: <420752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420752/commits/55d6bce7d86eca4edcbd716136f0be898d192454
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/me/memcached-exporter/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/me/memcached-exporter/package.nix

diff --git a/pkgs/by-name/me/memcached-exporter/package.nix b/pkgs/by-name/me/memcached-exporter/package.nix
new file mode 100644
index 000000000000..978ecc8a540e
--- /dev/null
+++ b/pkgs/by-name/me/memcached-exporter/package.nix
@@ -0,0 +1,31 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "memcached-exporter";
+  version = "0.15.3";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "memcached_exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y2y8XMR+YHbxFQFYqwtQ4aRi71jD6l3witEwjxAjuOc=";
+  };
+
+  vendorHash = "sha256-Q2b8/QA12HI6ynLU5aNmwOal+snHd1Be6p3UWk4DJhw=";
+
+  # Tests touch the network
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/prometheus/memcached_exporter/releases/tag/${finalAttrs.src.tag}";
+    description = "Exports metrics from memcached servers for consumption by Prometheus";
+    homepage = "https://github.com/prometheus/memcached_exporter";
+    license = lib.licenses.asl20;
+    mainProgram = "memcached_exporter";
+    teams = with lib.teams; [ deshaw ];
+  };
+})
