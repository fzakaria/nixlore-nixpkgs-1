From: "Dany Sluijk" <me@dany.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inputmodule-control: init at 0.2.0-unstable-2024-11-17
Date: Wed, 20 Nov 2024 15:24:26 +0000
Message-ID: <357581.patch.f9b427f95d22@nixpkgs.nixlore.dev>
In-Reply-To: <357581@nixpkgs.nixlore.dev>
References: <357581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357581/commits/f9b427f95d223f4bb49fb7621d9f510e7a577847
X-GitHub-Login: dsluijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/hardware/framework.nix          | 16 ++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../in/inputmodule-control/package.nix        | 39 +++++++++++++++++++
 4 files changed, 58 insertions(+)
 create mode 100644 nixos/modules/hardware/framework.nix
 create mode 100644 pkgs/by-name/in/inputmodule-control/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index b18dbef5fe7f..1a297ed31c7f 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -14,6 +14,8 @@
 
 - [Kimai](https://www.kimai.org/), a web-based multi-user time-tracking application. Available as [services.kimai](option.html#opt-services.kimai).
 
+- [Framework Inputmodule](https://github.com/FrameworkComputer/inputmodule-rs), a tool to control Framework 16 input modules such as the LED Matrix. Available as [hardware.framework.inputmodule.enable](options.html#opt-hardware.framework.inputmodule.enable).
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Backward Incompatibilities {#sec-release-25.05-incompatibilities}
diff --git a/nixos/modules/hardware/framework.nix b/nixos/modules/hardware/framework.nix
new file mode 100644
index 000000000000..571374f51cac
--- /dev/null
+++ b/nixos/modules/hardware/framework.nix
@@ -0,0 +1,16 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  options.hardware.framework = {
+    inputmodule.enable = lib.mkEnableOption "control software for the Framework 16 input modules";
+  };
+
+  config = lib.mkIf config.hardware.framework.inputmodule.enable {
+    environment.systemPackages = [ pkgs.inputmodule-control ];
+    services.udev.packages = [ pkgs.inputmodule-control ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e7a898f51af4..35f50ec662d3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -64,6 +64,7 @@
   ./hardware/digitalbitbox.nix
   ./hardware/flipperzero.nix
   ./hardware/flirc.nix
+  ./hardware/framework.nix
   ./hardware/gkraken.nix
   ./hardware/glasgow.nix
   ./hardware/gpgsmartcards.nix
diff --git a/pkgs/by-name/in/inputmodule-control/package.nix b/pkgs/by-name/in/inputmodule-control/package.nix
new file mode 100644
index 000000000000..32e61a9badd2
--- /dev/null
+++ b/pkgs/by-name/in/inputmodule-control/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  rustPlatform,
+  systemd,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "inputmodule-control";
+  version = "0.2.0-unstable-2024-11-17";
+
+  src = fetchFromGitHub {
+    owner = "FrameworkComputer";
+    repo = "inputmodule-rs";
+    rev = "262edffd35ad6aa7976aee38632f6b75695bc0a8";
+    hash = "sha256-d9Tvxch9VZbaWzwe69oQMqlCRcirkrtoFJd2SaXh+wY=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-iqB0JxRlIwdjTh+dPa3W5bwYVOFGWObmBXUETZC6Rk8=";
+  buildAndTestSubdir = "inputmodule-control";
+
+  buildInputs = [ systemd ];
+  nativeBuildInputs = [ pkg-config ];
+
+  postInstall = ''
+    mkdir -p $out/lib/udev/rules.d
+    cp release/50-framework-inputmodule.rules $out/lib/udev/rules.d/50-framework-inputmodule.rules
+  '';
+
+  meta = with lib; {
+    description = "Framework Laptop 16 Input Module";
+    homepage = "https://github.com/FrameworkComputer/inputmodule-rs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dsluijk ];
+    mainProgram = "inputmodule-control";
+    platforms = platforms.linux;
+  };
+}
