From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emiluaPlugins.bech32: init at 1.1.0
Date: Wed, 25 Sep 2024 01:48:39 +0000
Message-ID: <344333.patch.e155d9124580@nixpkgs.nixlore.dev>
In-Reply-To: <344333@nixpkgs.nixlore.dev>
References: <344333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344333/commits/e155d912458007965c4de439886f1e2c47104c07
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emilua-plugins/bech32/default.nix         | 64 +++++++++++++++++++
 pkgs/top-level/emilua-plugins.nix             |  1 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/emilua-plugins/bech32/default.nix

diff --git a/pkgs/development/emilua-plugins/bech32/default.nix b/pkgs/development/emilua-plugins/bech32/default.nix
new file mode 100644
index 000000000000..338913764b66
--- /dev/null
+++ b/pkgs/development/emilua-plugins/bech32/default.nix
@@ -0,0 +1,64 @@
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
+  cmake,
+  range-v3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "emilua-bech32";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    owner = "emilua";
+    repo = "bech32";
+    rev = "v${version}";
+    hash = "sha256-f4KFL2RV+fAVJrgaAQWKuLwlN440j9vBbiyk5fHrwiE=";
+  };
+
+  buildInputs = [
+    emilua
+    liburing
+    fmt
+    range-v3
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
+    cmake
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "Bech32 codec for Emilua";
+    homepage = "https://emilua.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ manipuladordedados ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
index 9706ef5ce9a8..59c7502cb38f 100644
--- a/pkgs/top-level/emilua-plugins.nix
+++ b/pkgs/top-level/emilua-plugins.nix
@@ -9,6 +9,7 @@ emilua:
 (lib.makeScope newScope (self: {
   inherit emilua;
   beast = self.callPackage ../development/emilua-plugins/beast { };
+  bech32 = self.callPackage ../development/emilua-plugins/bech32 { };
   botan = self.callPackage ../development/emilua-plugins/botan {
     inherit (pkgs) botan3;
   };
