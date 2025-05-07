From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencloud-desktop-shell-integration-resources: init at 1.0.0
Date: Wed, 07 May 2025 10:52:40 +0000
Message-ID: <404890.patch.2fb3885d5623@nixpkgs.nixlore.dev>
In-Reply-To: <404890@nixpkgs.nixlore.dev>
References: <404890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404890/commits/2fb3885d5623f9a7d4eaeb62a672d8bdaa4b2e89
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix

diff --git a/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix b/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix
new file mode 100644
index 000000000000..13a9c593090d
--- /dev/null
+++ b/pkgs/by-name/op/opencloud-desktop-shell-integration-resources/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opencloud-desktop-shell-integration-resources";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "desktop-shell-integration-resources";
+    tag = "v${version}";
+    hash = "sha256-TqJanrAKD3aNQu5jL1Dt0bn84dYBNGImAKBGsAY2xeU=";
+  };
+
+  buildInputs = [
+    kdePackages.extra-cmake-modules
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Shared assets for OpenCloud desktop shell integrations";
+    homepage = "https://github.com/opencloud-eu/desktop-shell-integration-resources";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ k900 ];
+    platforms = lib.platforms.all;
+  };
+}
