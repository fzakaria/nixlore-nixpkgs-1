From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-openpgp-card: init at 0.1.1
Date: Wed, 18 Jun 2025 18:50:17 +0000
Message-ID: <417923.patch.6514e0d864b5@nixpkgs.nixlore.dev>
In-Reply-To: <417923@nixpkgs.nixlore.dev>
References: <417923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417923/commits/6514e0d864b5e0ecf26e171d1d846811d8ec05f4
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ag/age-plugin-openpgp-card/package.nix    | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-plugin-openpgp-card/package.nix

diff --git a/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
new file mode 100644
index 000000000000..878e174579a4
--- /dev/null
+++ b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+
+  rustPlatform,
+
+  pcsclite,
+  pkg-config,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "age-plugin-openpgp-card";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "wiktor-k";
+    repo = "age-plugin-openpgp-card";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-uJmYtc+GxJZtCjLQla/h9vpTzPcsL+zbM2uvAQsfwIY=";
+  };
+
+  cargoHash = "sha256-YZGrEO6SOS0Kir+1d8shf54420cYjvcfKYS+T2NlEug=";
+
+  buildInputs = [ pcsclite ];
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = {
+    description = "Age plugin for using ed25519 on OpenPGP Card devices (Yubikeys, Nitrokeys)";
+    homepage = "https://github.com/wiktor-k/age-plugin-openpgp-card";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "age-plugin-openpgp-card";
+    maintainers = with lib.maintainers; [ nukdokplex ];
+  };
+})
