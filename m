From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.heif-image-plugin: init at 0.6.2
Date: Mon, 10 Mar 2025 14:50:52 +0000
Message-ID: <388710.patch.277176e8389c@nixpkgs.nixlore.dev>
In-Reply-To: <388710@nixpkgs.nixlore.dev>
References: <388710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388710/commits/277176e8389c9561b729ce440af249417bac1a88
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../heif-image-plugin/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/heif-image-plugin/default.nix

diff --git a/pkgs/development/python-modules/heif-image-plugin/default.nix b/pkgs/development/python-modules/heif-image-plugin/default.nix
new file mode 100644
index 000000000000..0216fa39fb53
--- /dev/null
+++ b/pkgs/development/python-modules/heif-image-plugin/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cffi,
+  piexif,
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "heif-image-plugin";
+  version = "0.6.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "uploadcare";
+    repo = "heif-image-plugin";
+    rev = "v${version}";
+    hash = "sha256-SlnnlBscNelNH0XkOenq3nolyqzRMK10SzVii61Moi4=";
+  };
+
+  propagatedBuildInputs = [
+    cffi
+    piexif
+    pillow
+  ];
+
+  meta = {
+    description = "Simple HEIF/HEIC images plugin for Pillow base on pyhief library";
+    homepage = "https://github.com/uploadcare/heif-image-plugin";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ratcornu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 366ee388f55b..682daa46045e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6376,6 +6376,8 @@ self: super: with self; {
 
   hebg = callPackage ../development/python-modules/hebg { };
 
+  heif-image-plugin = callPackage ../development/python-modules/heif-image-plugin { };
+
   help2man = callPackage ../development/python-modules/help2man { };
 
   helpdev = callPackage ../development/python-modules/helpdev { };
