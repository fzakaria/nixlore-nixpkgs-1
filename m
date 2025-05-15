From: "supinie" <86788874+supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] preflight: init at 0.5.1
Date: Thu, 15 May 2025 10:03:28 +0000
Message-ID: <407312.patch.452b15e8f253@nixpkgs.nixlore.dev>
In-Reply-To: <407312@nixpkgs.nixlore.dev>
References: <407312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407312/commits/452b15e8f2531eaecfcb4d8fa0c56f596fe651b9
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

review changes
---
 pkgs/by-name/ca/cargo-preflight/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-preflight/package.nix

diff --git a/pkgs/by-name/ca/cargo-preflight/package.nix b/pkgs/by-name/ca/cargo-preflight/package.nix
new file mode 100644
index 000000000000..db61725e9fc7
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-preflight/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-preflight";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "supinie";
+    repo = "cargo-preflight";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SL8c0eLsmBfUcmhC8uuUbupDTFLQWdeqRG3ImE1smvI=";
+  };
+
+  cargoHash = "sha256-q/JbaFr1ISe0OiKeGBQQlZ2TaMTJkLABilibcp98svM=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Custom Cargo subcommand to run local 'CI' on certain Git actions";
+    homepage = "https://github.com/supinie/cargo-preflight";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ supinie ];
+    platforms = lib.platforms.linux;
+  };
+})
