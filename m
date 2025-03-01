From: "AwesomeQubic" <ThatQubicWah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-clean-recursive: init at 1.0.0
Date: Sat, 01 Mar 2025 19:16:50 +0000
Message-ID: <386175.patch.578a358e20da@nixpkgs.nixlore.dev>
In-Reply-To: <386175@nixpkgs.nixlore.dev>
References: <386175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386175/commits/578a358e20da2810493d46f20492422b1bca06d2
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/cargo-clean-recursive/package.nix      | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-clean-recursive/package.nix

diff --git a/pkgs/by-name/ca/cargo-clean-recursive/package.nix b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
new file mode 100644
index 000000000000..355e29db73c0
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  makeWrapper,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-clean-recursive";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "IgaguriMK";
+    repo = "cargo-clean-recursive";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-H/t9FW7zxS+58lrvay/lmb0xFgpeJQ1dCIm0oSEtflA=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-PcUKvVm9pKyw4sxJo9m6UJhsVURdlAwp1so199DAQBI=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/cargo-clean-recursive \
+      --prefix PATH : ${lib.makeBinPath [ cargo ]}
+  '';
+
+  meta = {
+    description = "Cleans all projects under specified directory.";
+    mainProgram = "cargo-clean-recursive";
+    homepage = "https://github.com/IgaguriMK/cargo-clean-recursive";
+    license = with lib.licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [ qubic ];
+  };
+})
