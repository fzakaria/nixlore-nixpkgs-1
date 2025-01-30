From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adept: init at 2.1.1
Date: Thu, 30 Jan 2025 11:35:19 +0000
Message-ID: <377952.patch.2d00d93a8d5d@nixpkgs.nixlore.dev>
In-Reply-To: <377952@nixpkgs.nixlore.dev>
References: <377952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377952/commits/2d00d93a8d5da68677309b16b38fbf589babeda8
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adept/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ad/adept/package.nix

diff --git a/pkgs/by-name/ad/adept/package.nix b/pkgs/by-name/ad/adept/package.nix
new file mode 100644
index 000000000000..6eb215650d53
--- /dev/null
+++ b/pkgs/by-name/ad/adept/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  autoconf,
+  automake,
+  stdenv,
+  fetchurl,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "adept";
+  version = "2.1.1";
+
+  src = fetchurl {
+    url = "https://www.met.reading.ac.uk/clouds/adept/adept-${finalAttrs.version}.tar.gz";
+    hash = "sha256-DO8zToLfRSbTdhvdgxmmPnWCyWsvHMiDkXKQGLSCXEc=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Combined array and automatic differentiation library in C++";
+    homepage = "https://www.met.reading.ac.uk/clouds/adept/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      athas
+    ];
+  };
+})
