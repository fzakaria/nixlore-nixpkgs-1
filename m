From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway-wallet: init at 5.17.0
Date: Mon, 17 Jun 2024 00:39:12 +0000
Message-ID: <320395.patch.96d2da6316ca@nixpkgs.nixlore.dev>
In-Reply-To: <320395@nixpkgs.nixlore.dev>
References: <320395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320395/commits/96d2da6316cab2abbdfbf6d00671ce3bf1e135ad
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A private DeFi wallet for Linux based on the Railgun protocol.
---
 pkgs/by-name/ra/railway-wallet/package.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ra/railway-wallet/package.nix

diff --git a/pkgs/by-name/ra/railway-wallet/package.nix b/pkgs/by-name/ra/railway-wallet/package.nix
new file mode 100644
index 000000000000..6afa77779fe8
--- /dev/null
+++ b/pkgs/by-name/ra/railway-wallet/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "railway-wallet";
+  version = "5.17.0";
+
+  src = fetchurl {
+    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-linux-x86_64.AppImage";
+    hash = "sha256-6IBVbBkYJ6Qsh87sVbx/SKRC43M9D7RElBuOo+5MA14=";
+  };
+
+  meta = {
+    description = "Private DeFi wallet for Linux";
+    homepage = "https://www.railway.xyz";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mitchmindtree ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
