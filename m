From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbdev: init at 2024-12-13
Date: Thu, 15 Aug 2024 02:15:21 +0000
Message-ID: <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
In-Reply-To: <334750@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750/commits/cf54be2753cd3df7409a611a0311cabc83bf6ec6
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbdev/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/db/dbdev/package.nix

diff --git a/pkgs/by-name/db/dbdev/package.nix b/pkgs/by-name/db/dbdev/package.nix
new file mode 100644
index 000000000000..8c2d3129b02e
--- /dev/null
+++ b/pkgs/by-name/db/dbdev/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  darwin,
+  fetchFromGitHub,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dbdev";
+  version = "2024-12-13";
+  sourceRoot = "${src.name}/cli";
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "dbdev";
+    rev = "684b07312b2cf64d599ec114d66a6e3af351ba66";
+    sha256 = "S0Y3Yag+dit3Ef0dbe5YFFB1IACXYzoJFmGBSAEG3OA=";
+  };
+
+  cargoHash = "sha256-2Nzd2ZtsWamIRX+Lg829z4xmJCJGIaJsXs4PYw0h/m4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  # Needed to get openssl-sys to use pkg-config.
+  env.OPENSSL_NO_VENDOR = 1;
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
+
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Database Package Registry for Postgres";
+    mainProgram = "dbdev";
+    homepage = "https://github.com/supabase/dbdev";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ david-r-cox ];
+  };
+}
