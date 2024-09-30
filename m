From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librespeed-rust: init at unstable-2024-09-28
Date: Mon, 30 Sep 2024 12:55:17 +0000
Message-ID: <345505.patch.3544550d65d7@nixpkgs.nixlore.dev>
In-Reply-To: <345505@nixpkgs.nixlore.dev>
References: <345505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345505/commits/3544550d65d789bce9b2afac2d22dd324a8e341e
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librespeed-rust/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/li/librespeed-rust/package.nix

diff --git a/pkgs/by-name/li/librespeed-rust/package.nix b/pkgs/by-name/li/librespeed-rust/package.nix
new file mode 100644
index 000000000000..046362d08f3b
--- /dev/null
+++ b/pkgs/by-name/li/librespeed-rust/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "librespeed-rust";
+  version = "unstable-2024-09-28";
+
+  # https://github.com/librespeed/speedtest-rust/pull/7
+  src = fetchFromGitHub {
+    owner = "librespeed";
+    repo = "speedtest-rust";
+    rev = "a74f25d07da3eb665ce806e015c537264f7254c9";
+    hash = "sha256-+G1DFHQONXXg/5apSBlBkRvuLT4qCJaeFnQSLWt0CD0=";
+  };
+
+  cargoHash = "sha256-4TGm7vesjeJjPxFehFZG1wICs7P0gfKcot+Cu+3Ybt8=";
+
+  # error: linker `aarch64-linux-gnu-gcc` not found
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  postInstall = ''
+    cp -r assets $out/
+  '';
+
+  meta = {
+    description = "A very lightweight speed test implementation in Rust";
+    homepage = "https://github.com/librespeed/speedtest-rust";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ snaki ];
+    mainProgram = "librespeed-rs";
+  };
+}
