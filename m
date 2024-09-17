From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emiluaPlugins.secp256k1: init at 0.5.0
Date: Tue, 17 Sep 2024 17:51:08 +0000
Message-ID: <342594.patch.7308690e9aa5@nixpkgs.nixlore.dev>
In-Reply-To: <342594@nixpkgs.nixlore.dev>
References: <342594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342594/commits/7308690e9aa549c841b184dc5c4bd99c23cde3f1
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emilua-plugins/secp256k1/default.nix      | 62 +++++++++++++++++++
 pkgs/top-level/emilua-plugins.nix             |  3 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/emilua-plugins/secp256k1/default.nix

diff --git a/pkgs/development/emilua-plugins/secp256k1/default.nix b/pkgs/development/emilua-plugins/secp256k1/default.nix
new file mode 100644
index 000000000000..6b83ed573dc1
--- /dev/null
+++ b/pkgs/development/emilua-plugins/secp256k1/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  fetchFromGitLab,
+  gperf,
+  gawk,
+  gitUpdater,
+  pkg-config,
+  boost,
+  luajit_openresty,
+  asciidoctor,
+  emilua,
+  liburing,
+  openssl,
+  fmt,
+  secp256k1,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "emilua-secp256k1";
+  version = "0.5.0";
+
+  src = fetchFromGitLab {
+    owner = "emilua";
+    repo = "secp256k1";
+    rev = "v${version}";
+    hash = "sha256-xbyDKxuU03U0k4YSD7Sahw2Z4ZSpQHwrpWcSN0F5CCw=";
+  };
+
+  buildInputs = [
+    emilua
+    liburing
+    fmt
+    secp256k1
+    luajit_openresty
+    openssl
+    boost
+  ];
+
+  nativeBuildInputs = [
+    gperf
+    gawk
+    pkg-config
+    asciidoctor
+    meson
+    ninja
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "Emilua bindings to libsecp256k1";
+    homepage = "https://emilua.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ manipuladordedados ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
index 34c74f89c175..9706ef5ce9a8 100644
--- a/pkgs/top-level/emilua-plugins.nix
+++ b/pkgs/top-level/emilua-plugins.nix
@@ -14,4 +14,7 @@ emilua:
   };
   qt5 = self.callPackage ../development/emilua-plugins/qt5 { };
   qt6 = self.callPackage ../development/emilua-plugins/qt6 { };
+  secp256k1 = self.callPackage ../development/emilua-plugins/secp256k1 {
+    inherit (pkgs) secp256k1;
+  };
 }))
