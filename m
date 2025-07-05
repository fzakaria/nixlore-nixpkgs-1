From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vodozemac-bindings-cpp: init at 0.2.0
Date: Sat, 05 Jul 2025 16:36:56 +0000
Message-ID: <422739.patch.d48d23b27b5f@nixpkgs.nixlore.dev>
In-Reply-To: <422739@nixpkgs.nixlore.dev>
References: <422739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422739/commits/d48d23b27b5f7336cd3ca58935518fa9c31d71d2
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vo/vodozemac-bindings-cpp/package.nix     | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix

diff --git a/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
new file mode 100644
index 000000000000..0cebf21e882b
--- /dev/null
+++ b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cargo,
+  perl,
+  rustPlatform,
+  rustc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vodozemac-bindings-cpp";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    domain = "lily-is.land";
+    owner = "kazv";
+    repo = "vodozemac-bindings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DOc5GxMgpecJeQtkDSwvGD+bOyCZ8XRQ/uC/RAnKQv4=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-puMPW87zCTJhhtO6HXUa2xl7edAk546xT1x1rpyDJWU=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    perl
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
+  makeFlags = [ "-Ccpp" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "C++ bindings for the vodozemac cryptographic library";
+    homepage = "https://lily-is.land/kazv/vodozemac-bindings";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
