From: "nyawox" <nyawox.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.plugp100: init at 3.13.1
Date: Mon, 20 Nov 2023 14:37:54 +0000
Message-ID: <268729.patch.d0cf4be18bcb@nixpkgs.nixlore.dev>
In-Reply-To: <268729@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729/commits/d0cf4be18bcb4a015b586ccfdc251805665d16af
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plugp100/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/plugp100/default.nix

diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
new file mode 100644
index 000000000000..ccd7fe77f608
--- /dev/null
+++ b/pkgs/development/python-modules/plugp100/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  jsons,
+  requests,
+  aiohttp,
+  semantic-version,
+  cryptography,
+  scapy,
+  fetchFromGitHub,
+}:
+buildPythonPackage rec {
+  pname = "plugp100";
+  version = "3.13.1";
+
+  src = fetchFromGitHub {
+    owner = "petretiandrea";
+    repo = "plugp100";
+    rev = "v${version}";
+    hash = "sha256-83umSwYhhoZ5l1ShF+2HHTDGLicj2UVjCWHl9/MtUdU=";
+  };
+
+  propagatedBuildInputs = [
+    certifi
+    jsons
+    requests
+    aiohttp
+    semantic-version
+    cryptography
+    scapy
+  ];
+
+  # Requires local device(s)
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "plugp100"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/petretiandrea/plugp100/releases/tag/v${version}";
+    description = "Work in progress implementation of tapo protocol";
+    homepage = "https://github.com/petretiandrea/plugp100";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [nyawox];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c35fe1f8d793..37f254c49a30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8983,6 +8983,8 @@ self: super: with self; {
 
   phonenumbers = callPackage ../development/python-modules/phonenumbers { };
 
+  plugp100 = callPackage ../development/python-modules/plugp100 { };
+
   pkgutil-resolve-name = callPackage ../development/python-modules/pkgutil-resolve-name { };
 
   pkg-about = callPackage ../development/python-modules/pkg-about { };
