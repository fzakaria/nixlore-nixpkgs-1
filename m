From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sping: init at 0-unstable-2023-09-19
Date: Wed, 25 Jun 2025 09:50:38 +0000
Message-ID: <419826.patch.e021a58a0906@nixpkgs.nixlore.dev>
In-Reply-To: <419826@nixpkgs.nixlore.dev>
References: <419826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419826/commits/e021a58a09066b39d8ab63c2319c257cd6d4bcc2
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sping/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/sp/sping/package.nix

diff --git a/pkgs/by-name/sp/sping/package.nix b/pkgs/by-name/sp/sping/package.nix
new file mode 100644
index 000000000000..5804dae76ca8
--- /dev/null
+++ b/pkgs/by-name/sp/sping/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sping";
+  version = "0-unstable-2023-09-19";
+
+  src = fetchFromGitHub {
+    owner = "benjojo";
+    repo = "sping";
+    rev = "287083dd1ec5a2f999656f8f63c2c3284d0610c9";
+    hash = "sha256-tkvl0ewHpnbxCD0CZHjZmtdYB2NPntZnyT3L98+ezzg=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "split-ping can tell you what direction packet latency or loss is on";
+    homepage = "https://github.com/benjojo/sping";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "sping";
+  };
+})
