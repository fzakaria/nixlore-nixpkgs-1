From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ttymer: init at 0.0.1
Date: Mon, 20 Jan 2025 22:14:26 +0000
Message-ID: <375391.patch.0e54a26ff8ed@nixpkgs.nixlore.dev>
In-Reply-To: <375391@nixpkgs.nixlore.dev>
References: <375391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375391/commits/0e54a26ff8edf917aa3bdb0dfc8da6a1f621168b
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
index 000000000000..663a1c1d1d9f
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
+    rev = "v${version}";
+    hash = "sha256-5XknyjZXlOPPUspz3XdAsp2PVb0Jtk1rDjD6SnXVQbw=";
+
+  };
+  vendorHash = null;
+
+  meta = {
+    description = "A simple command line timer for linux written in go";
+    homepage = "https://github.com/darwincereska/ttymer/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ darwincereska ];
+  };
+
+}
