From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siketyan-ghr: init at 0.4.4
Date: Sat, 16 Nov 2024 18:00:09 +0000
Message-ID: <356529.patch.6e367c567030@nixpkgs.nixlore.dev>
In-Reply-To: <356529@nixpkgs.nixlore.dev>
References: <356529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356529/commits/6e367c5670308f3e132a5a11644ca46d4529b12b
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siketyan-ghr/package.nix | 62 ++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/si/siketyan-ghr/package.nix

diff --git a/pkgs/by-name/si/siketyan-ghr/package.nix b/pkgs/by-name/si/siketyan-ghr/package.nix
new file mode 100644
index 000000000000..2b0a24c0bbdf
--- /dev/null
+++ b/pkgs/by-name/si/siketyan-ghr/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  buildPackages,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  libgit2,
+  openssl,
+  stdenv,
+  zlib,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ghr";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "siketyan";
+    repo = "ghr";
+    rev = "v${version}";
+    hash = "sha256-L9+rcdt+MGZSCOJyCE4t/TT6Fjtxvfr9LBJYyRrx208=";
+  };
+
+  cargoHash = "sha256-HBVMDR+3UB+zWmvZXBph36bajTOAnvVGTGYooJtk9Zg=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+    zstd
+  ];
+
+  postInstall =
+    let
+      ghr = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/ghr";
+    in
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+      installShellCompletion --cmd ghr \
+        --bash <(${ghr} shell --completion bash) \
+        --fish <(${ghr} shell --completion fish)
+    '';
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  meta = with lib; {
+    description = "Yet another repository management with auto-attaching profiles";
+    homepage = "https://github.com/siketyan/ghr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sei40kr ];
+    mainProgram = "ghr";
+  };
+}
