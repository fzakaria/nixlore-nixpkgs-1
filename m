From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib-rs: init at 0.4.2-unstable-2025-03-04
Date: Mon, 10 Mar 2025 16:03:04 +0000
Message-ID: <388731.patch.1af3a684fb19@nixpkgs.nixlore.dev>
In-Reply-To: <388731@nixpkgs.nixlore.dev>
References: <388731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388731/commits/1af3a684fb191e6ac37da2a0a1df0679ae54e9c6
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlib-rs/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/zl/zlib-rs/package.nix

diff --git a/pkgs/by-name/zl/zlib-rs/package.nix b/pkgs/by-name/zl/zlib-rs/package.nix
new file mode 100644
index 000000000000..7cd63d210f00
--- /dev/null
+++ b/pkgs/by-name/zl/zlib-rs/package.nix
@@ -0,0 +1,54 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "zlib-rs";
+  version = "0.4.2-unstable-2025-03-04";
+
+  src = fetchFromGitHub {
+    owner = "trifectatechfoundation";
+    repo = "zlib-rs";
+    rev = "034e5f063ddd73cd8a511e4ad256e4e11552c4ff";
+    hash = "sha256-BDzrS4ZGavIKyLHXv2dZGpZYtXOZ6Gu/CP0LhetkcCg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-z7O3EiL6yx/2WHY1XGpfgUacMN/xFf5HTWkOPwxWRcg=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  supportedPlatform =
+    with stdenv.hostPlatform;
+    lib.concatStringsSep "-" [
+      (if isx86_64 then "x86_64" else "aarch64")
+      (if isLinux then "unknown-linux-gnu" else "apple-darwin")
+    ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 target/$supportedPlatform/release/*.rlib -t $out/lib
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust implementation of the zlib file format that is compatible with the zlib API";
+    homepage = "https://github.com/trifectatechfoundation/zlib-rs";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ KSJ2000 ];
+    platforms = lib.platforms.unix;
+  };
+}
