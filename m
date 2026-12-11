From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.keeper-pam-webrtc-rs: init at 2.2.14
Date: Fri, 11 Dec 2026 13:54:30 +0000
Message-ID: <600809.patch.ff22bd61197c@nixpkgs.nixlore.dev>
In-Reply-To: <600809@nixpkgs.nixlore.dev>
References: <600809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600809/commits/ff22bd61197cf6e3b913325668b193fa6b740835
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
(cherry picked from commit c1944ab6c6dc00fe70dbf1ccae9963b2a0f8b031)
---
 .../keeper-pam-webrtc-rs/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix

diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
new file mode 100644
index 000000000000..c2bff758c51e
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pkg-config,
+  rustPlatform,
+  zstd,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "keeper-pam-webrtc-rs";
+  version = "2.2.14";
+  pyproject = true;
+
+  # no public source repository
+  src = fetchPypi {
+    pname = "keeper_pam_webrtc_rs";
+    inherit (finalAttrs) version;
+    hash = "sha256-DRNlEPNFKnsuNwW/sG/rxbdMRGIQJB3JEQsmm146k+g=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Yzi/M5QzXaAMh/WXr9SRNJHnjBxVu/Ygir/x3IHH5mk=";
+  };
+
+  buildInputs = [ zstd ];
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  build-system = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  pythonImportsCheck = [ "keeper_pam_webrtc_rs" ];
+
+  meta = {
+    description = "WebRTC-based secure tunneling for Keeper PAM";
+    homepage = "https://pypi.org/project/keeper-pam-webrtc-rs/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0637f2350174..bf751e9796b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9300,6 +9300,10 @@ self: super: with self; {
 
   keeper-mlkem = callPackage ../development/python-modules/keeper-mlkem { };
 
+  keeper-pam-webrtc-rs = callPackage ../development/python-modules/keeper-pam-webrtc-rs {
+    inherit (pkgs) zstd;
+  };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   kegtron-ble = callPackage ../development/python-modules/kegtron-ble { };
