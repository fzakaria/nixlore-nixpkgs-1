From: "shimun" <shimun@shimun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bmputil: init at 0.1.3
Date: Sat, 21 Dec 2024 18:14:29 +0000
Message-ID: <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
In-Reply-To: <367176@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176/commits/cbcd3121c93c65458fa1ead496e77056510cad58
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmputil/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/bm/bmputil/package.nix

diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
new file mode 100644
index 000000000000..0bee84d8ed26
--- /dev/null
+++ b/pkgs/by-name/bm/bmputil/package.nix
@@ -0,0 +1,40 @@
+{
+  blackmagic,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "bmputil";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "blackmagic-debug";
+    repo = "bmputil";
+    tag = "v${version}";
+    hash = "sha256-LKtdwQbsPNEu3EDTowOXeFmi5OHOU3kq5f5xxevBjtM=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-32dTB5gOMgy6Fn62p68tAZB8AYwh1BAW+kwwuZPGJyM=";
+
+  postInstall = ''
+    install -Dm 444 ${blackmagic.src}/driver/99-blackmagic.rules $out/lib/udev/rules.d/99-blackmagic.rules
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Black Magic Probe Firmware Manager";
+    homepage = "https://github.com/blackmagic-debug/bmputil";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "bmputil";
+    maintainers = [ lib.maintainers.shimun ];
+  };
+}
