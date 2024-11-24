From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Rename default.nix to package.nix
Date: Sun, 24 Nov 2024 03:32:47 +0000
Message-ID: <358612.patch.2a25154a1a53@nixpkgs.nixlore.dev>
In-Reply-To: <358612@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612/commits/2a25154a1a53b2b8109fd827d1ed1f92487a35a2
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distant/default.nix | 39 -----------------------------
 pkgs/by-name/di/distant/package.nix | 39 +++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/di/distant/default.nix
 create mode 100644 pkgs/by-name/di/distant/package.nix

diff --git a/pkgs/by-name/di/distant/default.nix b/pkgs/by-name/di/distant/default.nix
deleted file mode 100644
index d1741dfca9a5..000000000000
--- a/pkgs/by-name/di/distant/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  perl,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "distant";
-  version = "0.20.0";
-
-  src = fetchFromGitHub {
-    owner = "chipsenkbeil";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-DcnleJUAeYg3GSLZljC3gO9ihiFz04dzT/ddMnypr48=";
-  };
-
-  cargoHash = "sha256-7MNNdm4b9u5YNX04nBtKcrw+phUlpzIXo0tJVfcgb40=";
-  nativeBuildInputs = [
-    pkg-config
-    perl
-  ];
-  buildInputs = [ openssl ];
-  doCheck = false;
-
-  meta = {
-    description = "Distant - A fast, secure remote development tool";
-    homepage = "https://github.com/chipsenkbeil/distant";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      chipsenkbeil
-      westernwontons
-      fe2-Nyxar
-    ];
-  };
-}
diff --git a/pkgs/by-name/di/distant/package.nix b/pkgs/by-name/di/distant/package.nix
new file mode 100644
index 000000000000..d1741dfca9a5
--- /dev/null
+++ b/pkgs/by-name/di/distant/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  perl,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "distant";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "chipsenkbeil";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-DcnleJUAeYg3GSLZljC3gO9ihiFz04dzT/ddMnypr48=";
+  };
+
+  cargoHash = "sha256-7MNNdm4b9u5YNX04nBtKcrw+phUlpzIXo0tJVfcgb40=";
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+  buildInputs = [ openssl ];
+  doCheck = false;
+
+  meta = {
+    description = "Distant - A fast, secure remote development tool";
+    homepage = "https://github.com/chipsenkbeil/distant";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      chipsenkbeil
+      westernwontons
+      fe2-Nyxar
+    ];
+  };
+}
