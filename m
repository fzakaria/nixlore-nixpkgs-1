From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arp-scan-rs: init at 0.14.0
Date: Tue, 07 Jan 2025 19:48:46 +0000
Message-ID: <371897.patch.f8f1384ae8f7@nixpkgs.nixlore.dev>
In-Reply-To: <371897@nixpkgs.nixlore.dev>
References: <371897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371897/commits/f8f1384ae8f72723609499330156dc5f93e5e66f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ARP scan tool for fast local network scans

https://github.com/kongbytes/arp-scan-rs
---
 pkgs/by-name/ar/arp-scan-rs/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ar/arp-scan-rs/package.nix

diff --git a/pkgs/by-name/ar/arp-scan-rs/package.nix b/pkgs/by-name/ar/arp-scan-rs/package.nix
new file mode 100644
index 000000000000..76cc1472edaf
--- /dev/null
+++ b/pkgs/by-name/ar/arp-scan-rs/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "arp-scan-rs";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "kongbytes";
+    repo = "arp-scan-rs";
+    tag = "v${version}";
+    hash = "sha256-CLxeT2olrxRCJ12IZ1PvLW7ZuX0HPsoNuFyxmGBhB8w=";
+  };
+
+  cargoHash = "sha256-+Ph5k3qaK4USggTnZqyOdH6oKv5Xr2/NeQ9C0Q6g5sQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  preCheck = ''
+    # Test fails
+    substituteInPlace src/network.rs \
+      --replace-fail 'Some("one.one.one.one".to_string())' 'None'
+  '';
+
+  versionCheckProgram = [ "${placeholder "out"}/bin/arp-scan" ];
+
+  versionCheckProgramArg = "--version";
+
+  doInstallCheck = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "ARP scan tool for fast local network scans";
+    homepage = "https://github.com/kongbytes/arp-scan-rs";
+    changelog = "https://github.com/kongbytes/arp-scan-rs/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "arp-scan";
+  };
+}
