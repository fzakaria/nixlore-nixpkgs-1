From: "Petr Hodina" <phodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pidng: init at 0-unstable-2025-01-21
Date: Sun, 18 May 2025 18:12:47 +0000
Message-ID: <408455.patch.af63b0c66222@nixpkgs.nixlore.dev>
In-Reply-To: <408455@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455/commits/af63b0c66222e96b040126c6871f881bb374c4e8
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pidng/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pidng/default.nix

diff --git a/pkgs/development/python-modules/pidng/default.nix b/pkgs/development/python-modules/pidng/default.nix
new file mode 100644
index 000000000000..0fe9555ee0f4
--- /dev/null
+++ b/pkgs/development/python-modules/pidng/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "pidng";
+  version = "0-unstable-2025-01-21";
+
+  src = fetchFromGitHub {
+    owner = "schoolpost";
+    repo = "PiDNG";
+    rev = "e2f5a8da509c46ea8f85117e2a4ee27ccb60a7ce";
+    sha256 = "sha256-+VXC382k5hVEWkSRyiYUbmupZoBCkQmUd8NH3sxXaIo=";
+  };
+
+  format = "setuptools";
+
+  propagatedBuildInputs = [ numpy ];
+
+  pythonImportsCheck = [ "pidng" ];
+
+  meta = with lib; {
+    description = "Converts Raspberry Pi raw Bayer data to DNG format";
+    homepage = "https://github.com/schoolpost/PiDNG";
+    license = licenses.mit;
+    maintainers = with maintainers; [ phodina ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82871be7f8dc..465ee9772932 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11684,6 +11684,8 @@ self: super: with self; {
 
   pid = callPackage ../development/python-modules/pid { };
 
+  pidng = callPackage ../development/python-modules/pidng { };
+
   piep = callPackage ../development/python-modules/piep { };
 
   piexif = callPackage ../development/python-modules/piexif { };
