From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler-mdb: init at 1.0.0
Date: Thu, 01 May 2025 14:12:18 +0000
Message-ID: <403322.patch.30eebcb427ed@nixpkgs.nixlore.dev>
In-Reply-To: <403322@nixpkgs.nixlore.dev>
References: <403322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403322/commits/30eebcb427edfc42fa7bc114f192434bee411db1
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-mdb/package.nix | 57 +++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ta/taler-mdb/package.nix

diff --git a/pkgs/by-name/ta/taler-mdb/package.nix b/pkgs/by-name/ta/taler-mdb/package.nix
new file mode 100644
index 000000000000..eea1b1d85b06
--- /dev/null
+++ b/pkgs/by-name/ta/taler-mdb/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  pkg-config,
+  curl,
+  gnunet,
+  jansson,
+  libgcrypt,
+  libmicrohttpd,
+  libnfc,
+  libsodium,
+  qrencode,
+  taler-exchange,
+  taler-merchant,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taler-mdb";
+  version = "1.0.0";
+
+  src = fetchgit {
+    url = "https://git.taler.net/taler-mdb.git";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-AAFnF8bN2Pnhy8OZbgA6CRHBIC6iP785HpVjPEVu+IQ=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    gnunet
+    jansson
+    libgcrypt
+    libmicrohttpd
+    libnfc
+    libsodium
+    qrencode
+    taler-exchange
+    taler-merchant
+  ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://git.taler.net/taler-mdb.git";
+    description = "Sales integration with the Multi-Drop-Bus of Snack machines, NFC readers and QR code display";
+    license = lib.licenses.agpl3Plus;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "taler-mdb";
+  };
+})
