From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lon: init at 0.2.0
Date: Thu, 20 Mar 2025 14:52:56 +0000
Message-ID: <391580.patch.32fc03cbf131@nixpkgs.nixlore.dev>
In-Reply-To: <391580@nixpkgs.nixlore.dev>
References: <391580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391580/commits/32fc03cbf1318c21803673d74c09c0ef656a5446
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a package for lon, a minimal Nix dependency / lockfile manager.
---
 pkgs/by-name/lo/lon/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/lo/lon/package.nix

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
new file mode 100644
index 000000000000..9fa33e864e1f
--- /dev/null
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -0,0 +1,30 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lon";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "nikstur";
+    repo = "lon";
+    tag = version;
+    hash = "sha256-VGvK0ahBl440NMs03WqmP7T4a1DP13yfX47YI84rlGU=";
+  };
+
+  sourceRoot = "source/rust/lon";
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-YzQ6A1dH2D56/3inAmsE6G5rCnpWhDawxk6+FMWfhkc=";
+
+  meta = {
+    description = "Lock & update Nix dependencies";
+    homepage = "https://github.com/nikstur/lon";
+    maintainers = with lib.maintainers; [ ma27 ];
+    license = lib.licenses.mit;
+    mainProgram = "lon";
+  };
+}
