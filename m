From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluelog: init at 1.1.2
Date: Mon, 06 Jan 2025 04:35:13 +0000
Message-ID: <371343.patch.e0182f1cb8a4@nixpkgs.nixlore.dev>
In-Reply-To: <371343@nixpkgs.nixlore.dev>
References: <371343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371343/commits/e0182f1cb8a4df6ba4ceec0f2516054edcc6bebe
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing package for https://github.com/NixOS/nixpkgs/issues/81418
---
 pkgs/by-name/bl/bluelog/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluelog/package.nix

diff --git a/pkgs/by-name/bl/bluelog/package.nix b/pkgs/by-name/bl/bluelog/package.nix
new file mode 100644
index 000000000000..85836400a73c
--- /dev/null
+++ b/pkgs/by-name/bl/bluelog/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bluez,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bluelog";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "MS3FGX";
+    repo = pname;
+    tag = version;
+    hash = "sha256-Si/uqZ3P0KzrU9jstfkwMj2/1yHGBO1HkNWNbU/99dk=";
+  };
+
+  buildInputs = [ bluez ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://github.com/MS3FGX/Bluelog";
+    description = "A highly configurable Linux Bluetooth scanner with optional web interface.";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    changelog = "https://github.com/MS3FGX/Bluelog/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
