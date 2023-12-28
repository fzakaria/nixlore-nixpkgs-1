From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] relnotes: init at 0.1.2
Date: Thu, 28 Dec 2023 23:45:06 +0000
Message-ID: <277438.patch.be5c5b714ca3@nixpkgs.nixlore.dev>
In-Reply-To: <277438@nixpkgs.nixlore.dev>
References: <277438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277438/commits/be5c5b714ca3d7bf3e873f5fd630e400f21d6616
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/relnotes/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/re/relnotes/package.nix

diff --git a/pkgs/by-name/re/relnotes/package.nix b/pkgs/by-name/re/relnotes/package.nix
new file mode 100644
index 000000000000..4cfe5b830260
--- /dev/null
+++ b/pkgs/by-name/re/relnotes/package.nix
@@ -0,0 +1,46 @@
+{
+  darwin,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "relnotes";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "EmbarkStudios";
+    repo = "relnotes";
+    rev = "v${version}";
+    hash = "sha256-3Jv5GTB528wZRpQlJtoqqTEL0OA9Cf0htgZbS5H4Xrw=";
+  };
+
+  cargoHash = "sha256-earxhVkEhHZipvSHTKzoINIq0/PGyt6CY35mv+ksv1E=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ]
+    ++ lib.optionals stdenv.isLinux [ (lib.getDev openssl) ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://github.com/EmbarkStudios/relnotes";
+    description = "Automatic GitHub Release Notes";
+    changelog = "https://github.com/EmbarkStudios/relnotes/blob/${src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    mainProgram = "relnotes";
+    maintainers = with lib.maintainers; [ david-r-cox ];
+    platforms = lib.platforms.darwin;
+  };
+}
