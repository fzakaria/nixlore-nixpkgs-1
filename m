From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ttymer: init at 0.0.1
Date: Mon, 20 Jan 2025 23:12:26 +0000
Message-ID: <375405.patch.83086c80177e@nixpkgs.nixlore.dev>
In-Reply-To: <375405@nixpkgs.nixlore.dev>
References: <375405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375405/commits/83086c80177e880c205e4f8afd0ddf75bfbbfed1
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttymer/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttymer/package.nix

diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
new file mode 100644
index 000000000000..850d9ee0afa5
--- /dev/null
+++ b/pkgs/by-name/tt/ttymer/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "ttymer";
+  version = "0.0.1";
+  src = fetchFromGitHub {
+    owner = "darwincereska";
+    repo = "ttymer";
+    tag = "v${version}";
+    hash = "sha256-5XknyjZXlOPPUspz3XdAsp2PVb0Jtk1rDjD6SnXVQbw=";
+
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Simple command line timer for linux written in go";
+    homepage = "https://github.com/darwincereska/ttymer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ darwincereska ];
+  };
+}
