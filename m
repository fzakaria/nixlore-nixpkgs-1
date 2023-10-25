From: "Josh Kitman" <josh.kitman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrs-esplora: init at adedee15f1fe460398a7045b292604df2161adc0
Date: Wed, 25 Oct 2023 20:06:57 +0000
Message-ID: <263424.patch.d14ca016ac6c@nixpkgs.nixlore.dev>
In-Reply-To: <263424@nixpkgs.nixlore.dev>
References: <263424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263424/commits/d14ca016ac6cf5e4fa4f1cea83b560a1f46812ce
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/electrs-esplora/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/blockchains/electrs-esplora/default.nix

diff --git a/pkgs/applications/blockchains/electrs-esplora/default.nix b/pkgs/applications/blockchains/electrs-esplora/default.nix
new file mode 100644
index 000000000000..21c8e9de0391
--- /dev/null
+++ b/pkgs/applications/blockchains/electrs-esplora/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, rocksdb_6_23
+, Security
+}:
+let
+  rocksdb = rocksdb_6_23;
+in
+rustPlatform.buildRustPackage {
+  pname = "electrs-esplora";
+  # last tagged versoin is far behind master
+  version = "20230218";
+
+  src = fetchFromGitHub {
+    owner = "Blockstream";
+    repo = "electrs";
+    rev = "adedee15f1fe460398a7045b292604df2161adc0";
+    hash = "sha256-KnN5C7wFtDF10yxf+1dqIMUb8Q+UuCz4CMQrUFAChuA=";
+  };
+
+  cargoHash = "sha256-tM5IFiIYX2SlAp6Q5uccVjW6TgOf5MfoFrLXz3GlZ90=";
+
+  # needed for librocksdb-sys
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+
+  # link rocksdb dynamically
+  ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
+  ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
+
+  # rename to avoid a name conflict with other electrs package
+  postInstall = ''
+    mv $out/bin/electrs $out/bin/electrs-esplora
+  '';
+
+  meta = with lib; {
+    description = "Blockstream's re-implementation of Electrum Server for Esplora";
+    homepage = "https://github.com/Blockstream/electrs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dpc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a42b5dc813b7..6d82de6a2812 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37088,6 +37088,10 @@ with pkgs;
 
   erigon = callPackage ../applications/blockchains/erigon { };
 
+  electrs-esplora = callPackage ../applications/blockchains/electrs-esplora {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   exodus = callPackage ../applications/blockchains/exodus { };
 
   faraday = callPackage ../applications/blockchains/faraday { };
