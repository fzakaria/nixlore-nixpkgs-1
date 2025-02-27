From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] strfry: init at 1.0.4
Date: Thu, 27 Feb 2025 16:24:09 +0000
Message-ID: <385587.patch.e6b51c9110db@nixpkgs.nixlore.dev>
In-Reply-To: <385587@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587/commits/e6b51c9110dbfff2d43aa5c8dd9be0a4ba5985ff
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strfry/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/st/strfry/package.nix

diff --git a/pkgs/by-name/st/strfry/package.nix b/pkgs/by-name/st/strfry/package.nix
new file mode 100644
index 000000000000..be99854c55f0
--- /dev/null
+++ b/pkgs/by-name/st/strfry/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+  openssl,
+  lmdb,
+  flatbuffers,
+  libuv,
+  libnotify,
+  secp256k1,
+  zlib-ng,
+  zstd,
+}:
+stdenv.mkDerivation {
+  pname = "strfry";
+  version = "1.0.4";
+  src = fetchFromGitHub {
+    owner = "hoytech";
+    repo = "strfry";
+    tag = "1.0.4";
+    hash = "sha256-2+kPUgyb9ZtC51EK66d3SX2zyqnS6lju2jkIhakcudg";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    perl
+  ];
+
+  buildInputs = [
+    openssl # libssl-dev
+    lmdb # liblmdb-dev
+    flatbuffers # libflatbuffers-dev
+    libuv # libuv1-dev
+    libnotify # libnotify-dev
+    secp256k1 # libsecp256k1-dev
+    zlib-ng # alternative to zlib1g-dev
+    zstd # libzstd-dev
+  ];
+
+  postPatch = ''
+    patchShebangs golpe/
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make -j$NIX_BUILD_CORES
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp ./strfry $out/bin/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Strfry: A nostr relay implementation in C++";
+    homepage = "https://github.com/hoytech/strfry";
+    mainProgram = "strfry";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felixzieger ];
+    platforms = lib.platforms.linux;
+  };
+}
