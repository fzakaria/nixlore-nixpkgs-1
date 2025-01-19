From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.rfc3161-client: init at 1.0.0
Date: Sun, 19 Jan 2025 09:16:29 +0000
Message-ID: <374983.patch.a1009efabf31@nixpkgs.nixlore.dev>
In-Reply-To: <374983@nixpkgs.nixlore.dev>
References: <374983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374983/commits/a1009efabf319a3c83995eb3390ca1c83223102f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rfc3161-client/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/rfc3161-client/default.nix

diff --git a/pkgs/development/python-modules/rfc3161-client/default.nix b/pkgs/development/python-modules/rfc3161-client/default.nix
new file mode 100644
index 000000000000..6d56846dbee0
--- /dev/null
+++ b/pkgs/development/python-modules/rfc3161-client/default.nix
@@ -0,0 +1,52 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  perl,
+  cryptography,
+  rustPlatform,
+  pretend,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "rfc3161-client";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "trailofbits";
+    repo = "rfc3161-client";
+    tag = "v${version}";
+    hash = "sha256-fdNpM5fQnvwBgeL/adIb74pywtK6+8dLxc6kIVgCOCw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src pname;
+    hash = "sha256-jpysrco+dybMwiKOa21uLKqsOeYFFERL7XKND7gPwX8=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    perl
+  ];
+
+  dependencies = [
+    cryptography
+    pretend
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/trailofbits/rfc3161-client";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    changelog = "https://github.com/trailofbits/rfc3161-client/releases/tag/v${version}";
+    description = "Opinionated Python RFC3161 Client";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54ea65a96643..ff3cd8bb7b51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14144,6 +14144,8 @@ self: super: with self; {
 
   reverse-geocode = callPackage ../development/python-modules/reverse-geocode { };
 
+  rfc3161-client = callPackage ../development/python-modules/rfc3161-client { };
+
   rfc3339 = callPackage ../development/python-modules/rfc3339 { };
 
   rfc3339-validator = callPackage ../development/python-modules/rfc3339-validator { };
