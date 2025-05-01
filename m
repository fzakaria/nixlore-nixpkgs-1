From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler-twister: init at 1.0.0
Date: Thu, 01 May 2025 14:34:02 +0000
Message-ID: <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
In-Reply-To: <403332@nixpkgs.nixlore.dev>
References: <403332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403332/commits/17ae116c3e62c0432951b85d147950d72a2dc48c
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-twister/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ta/taler-twister/package.nix

diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
new file mode 100644
index 000000000000..0183ab9405cd
--- /dev/null
+++ b/pkgs/by-name/ta/taler-twister/package.nix
@@ -0,0 +1,50 @@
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
+  libsodium,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taler-twister";
+  version = "1.0.0";
+
+  src = fetchgit {
+    url = "https://git.taler.net/twister.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ir+kU9bCWwhqR88hmNHB5cm1DXOQowI5y6GdhWpX/L0=";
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
+    libsodium
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://git.taler.net/twister.git";
+    description = "Fault injector for HTTP traffic";
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ ];
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "twister";
+    platforms = lib.platforms.linux;
+  };
+})
