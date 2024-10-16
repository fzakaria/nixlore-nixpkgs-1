From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefi-firmware-parser: init at 1.12
Date: Wed, 16 Oct 2024 13:19:18 +0000
Message-ID: <349032.patch.7fdcedf43f3b@nixpkgs.nixlore.dev>
In-Reply-To: <349032@nixpkgs.nixlore.dev>
References: <349032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349032/commits/7fdcedf43f3b08db42d18e9c7e15d1a089c400c4
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ue/uefi-firmware-parser/package.nix       | 39 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ue/uefi-firmware-parser/package.nix

diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
new file mode 100644
index 000000000000..3f8e4cfc193d
--- /dev/null
+++ b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "uefi-firmware-parser";
+  version = "1.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "theopolis";
+    repo = "uefi-firmware-parser";
+    rev = "v${version}";
+    hash = "sha256-Yiw9idmvSpx4CcVrXHznR8vK/xl7DTL+L7k4Nvql2B8=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = [ python3.pkgs.future ];
+
+  pythonImportsCheck = [ "uefi_firmware" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
+    homepage = "https://github.com/theopolis/uefi-firmware-parser";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ KSJ2000 ];
+    mainProgram = "uefi-firmware-parser";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2b156761aa47..eefc487fe01b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1238,7 +1238,6 @@ mapAliases {
   ubuntu_font_family = ubuntu-classic; # Added 2024-02-19
   uclibc = uclibc-ng; # Added 2022-06-16
   uclibcCross = uclibc-ng; # Added 2022-06-16
-  uefi-firmware-parser = throw "The uefi-firmware-parser package was dropped since it was unmaintained."; # Added 2024-06-21
   unicorn-emu = throw "'unicorn-emu' has been renamed to/replaced by 'unicorn'"; # Converted to throw 2024-10-17
   uniffi-bindgen = throw "uniffi-bindgen has been removed since upstream no longer provides a standalone package for the CLI";
   unifi-poller = unpoller; # Added 2022-11-24
