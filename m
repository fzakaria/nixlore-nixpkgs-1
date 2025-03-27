From: "Marcos Benevides" <marcos.schonfinkel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretls: init at 3.8.1
Date: Thu, 27 Mar 2025 15:41:43 +0000
Message-ID: <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
In-Reply-To: <393761@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761/commits/1e71d05f752c859d79a3b81d5888c67f503b9f98
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---------

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/li/libretls/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/li/libretls/package.nix

diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
new file mode 100644
index 000000000000..83458085b9e6
--- /dev/null
+++ b/pkgs/by-name/li/libretls/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  libtool,
+  openssl,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libretls";
+  version = "3.8.1";
+
+  src = fetchgit {
+    url = "https://git.causal.agency/libretls";
+    tag = finalAttrs.version;
+    hash = "sha256-cFu9v8vOkfvIj/OfD0Er3n+gbH1h1CHOHA6a0pJuwXY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    libtool
+  ];
+
+  autoreconfFlags = [
+    "--force"
+    "--install"
+  ];
+
+  buildInputs = [ openssl ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Libtls for OpenSSL";
+    homepage = "https://git.causal.agency/libretls/about/";
+    changelog = "https://git.causal.agency/libretls/tag/?h=${finalAttrs.version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ mtrsk ];
+  };
+})
