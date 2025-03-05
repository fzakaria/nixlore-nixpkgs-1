From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alistral: init at 0.5.2
Date: Wed, 05 Mar 2025 20:18:50 +0000
Message-ID: <387385.patch.7905d342d4f2@nixpkgs.nixlore.dev>
In-Reply-To: <387385@nixpkgs.nixlore.dev>
References: <387385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387385/commits/7905d342d4f2ee43089b43fae65688daf9b45f01
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alistral/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/al/alistral/package.nix

diff --git a/pkgs/by-name/al/alistral/package.nix b/pkgs/by-name/al/alistral/package.nix
new file mode 100644
index 000000000000..0b88fecf5822
--- /dev/null
+++ b/pkgs/by-name/al/alistral/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "alistral";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "RustyNova016";
+    repo = "Alistral";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bt0WCmnk/DAEuQeEvBe5Vdk/AxpfRAafPiEJ7v8HK8Y=";
+  };
+
+  # remove if updating to rust 1.85
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]'\
+      --replace-fail 'rust-version = "1.85.0"' ""
+  '';
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-BxJmoJbnGfsA+YCvzUvgnkoHl/ClrwHoE3NjlctjCxA=";
+
+  env.RUSTC_BOOTSTRAP = 1;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  # Wants to create config file where it s not allowed
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://rustynova016.github.io/Alistral/";
+    changelog = "https://github.com/RustyNova016/Alistral/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Power tools for Listenbrainz";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+    mainProgram = "alistral";
+  };
+})
