From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ttymer: init at 1.0.1
Date: Wed, 22 Jan 2025 20:21:37 +0000
Message-ID: <375920.patch.902e52db08b2@nixpkgs.nixlore.dev>
In-Reply-To: <375920@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920/commits/902e52db08b23a32aed08e6744ee82d36578dff1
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
index 000000000000..7f795ff45fad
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
+  version = "1.0.1";
+  src = fetchFromGitHub {
+    owner = "darwincereska";
+    repo = "ttymer";
+    tag = "v${version}";
+    hash = "sha256-a3+TAGBz1br2TCu9FxtUN4G3H84NZwwV/fFg5/HbJ2k=";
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
