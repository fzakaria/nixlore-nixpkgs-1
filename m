From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sscep: init at 0.10.0
Date: Fri, 23 Aug 2024 16:17:52 +0000
Message-ID: <336812.patch.35c38039443a@nixpkgs.nixlore.dev>
In-Reply-To: <336812@nixpkgs.nixlore.dev>
References: <336812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336812/commits/35c38039443a6f02b9effd35ef9db3f69bc43bc7
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sscep/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ss/sscep/package.nix

diff --git a/pkgs/by-name/ss/sscep/package.nix b/pkgs/by-name/ss/sscep/package.nix
new file mode 100644
index 000000000000..52e97fe18f7e
--- /dev/null
+++ b/pkgs/by-name/ss/sscep/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  openssl,
+  autoreconfHook,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sscep";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "certnanny";
+    repo = "sscep";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wlxQONOCLPuNdI6AyMJoLP09cs+ak7Jv9idhXTT5RWA=";
+  };
+
+  buildInputs = [ openssl ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Client-only implementation of the SCEP (Cisco System's Simple Certificate Enrollment Protocol)";
+    homepage = "https://github.com/certnanny/sscep";
+    maintainers = [ lib.maintainers.stv0g ];
+    license = [
+      lib.licenses.bsd2
+      lib.licenses.openssl
+    ];
+    platforms = lib.platforms.all;
+  };
+})
