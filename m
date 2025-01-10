From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix.plugins.mollie: init at 2.2.1
Date: Fri, 10 Jan 2025 22:47:08 +0000
Message-ID: <372772.patch.2ae93bef2c2c@nixpkgs.nixlore.dev>
In-Reply-To: <372772@nixpkgs.nixlore.dev>
References: <372772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372772/commits/2ae93bef2c2cee220ad07912f58201193f32c2a4
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/plugins/default.nix |  2 ++
 pkgs/by-name/pr/pretix/plugins/mollie.nix  | 36 ++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/mollie.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/default.nix b/pkgs/by-name/pr/pretix/plugins/default.nix
index 5e3b8fa20142..12c9b6fa02bf 100644
--- a/pkgs/by-name/pr/pretix/plugins/default.nix
+++ b/pkgs/by-name/pr/pretix/plugins/default.nix
@@ -4,6 +4,8 @@
 }:
 
 {
+  mollie = callPackage ./mollie.nix { };
+
   pages = callPackage ./pages.nix { };
 
   passbook = callPackage ./passbook.nix { };
diff --git a/pkgs/by-name/pr/pretix/plugins/mollie.nix b/pkgs/by-name/pr/pretix/plugins/mollie.nix
new file mode 100644
index 000000000000..da15098b01d2
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/mollie.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-mollie";
+  version = "2.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-mollie";
+    tag = "v${version}";
+    hash = "sha256-utrdFrE4XHDTi/45gUTFarD+PQoGIHc4gTkDR8dGu40=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "pretix_mollie"
+  ];
+
+  meta = {
+    description = "Mollie payments for pretix";
+    homepage = "https://github.com/pretix/pretix-mollie";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
