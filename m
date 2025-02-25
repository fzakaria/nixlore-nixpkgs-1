From: "Richard Palethorpe" <io@richiejp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redis-dump-go: init at 0.8.2
Date: Tue, 25 Feb 2025 22:30:23 +0000
Message-ID: <385110.patch.bdfc503c63fc@nixpkgs.nixlore.dev>
In-Reply-To: <385110@nixpkgs.nixlore.dev>
References: <385110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385110/commits/bdfc503c63fc5beb12a37a618f709e8a6ad16c3e
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redis-dump-go/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/re/redis-dump-go/package.nix

diff --git a/pkgs/by-name/re/redis-dump-go/package.nix b/pkgs/by-name/re/redis-dump-go/package.nix
new file mode 100644
index 000000000000..9ca8d2243a31
--- /dev/null
+++ b/pkgs/by-name/re/redis-dump-go/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "redis-dump-go";
+  version = "0.8.2";
+
+  vendorHash = null;
+
+  src = fetchFromGitHub {
+    owner = "yannh";
+    repo = "redis-dump-go";
+    tag = "v${version}";
+    hash = "sha256-+5iYigtMQvd6D90mpKyMa7ZKm2UDtCG91uFZ7dURBT4=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/yannh/redis-dump-go";
+    description = "Dump Redis keys to a file in RESP format using multiple connections";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.richiejp ];
+    changelog = "https://github.com/yannh/redis-dump-go/releases/tag/v${version}";
+  };
+}
