From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fitdecode: init at 0.10.0
Date: Thu, 28 Dec 2023 19:09:27 +0000
Message-ID: <277386.patch.f796c8202b6a@nixpkgs.nixlore.dev>
In-Reply-To: <277386@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386/commits/f796c8202b6aef76248439b27ad58370cd3aee2d
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fitdecode/default.nix      | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/fitdecode/default.nix

diff --git a/pkgs/development/python-modules/fitdecode/default.nix b/pkgs/development/python-modules/fitdecode/default.nix
new file mode 100644
index 000000000000..02bfd6a1bbaf
--- /dev/null
+++ b/pkgs/development/python-modules/fitdecode/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "fitdecode";
+  version = "0.10.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-G4XRMDyHZQwRN3pzInV+qhyvIpd2u9W1RVkd1oFRI+Q=";
+  };
+
+  doCheck = false;
+
+  meta = {
+    description = "A FIT file parsing and decoding library written in Python3";
+    homepage = "https://github.com/polyvertex/fitdecode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ antonmosich ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b973dcbacd0..60697d9ed8b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4871,6 +4871,8 @@ self: super: with self; {
 
   fitbit = callPackage ../development/python-modules/fitbit { };
 
+  fitdecode = callPackage ../development/python-modules/fitdecode { };
+
   fitfile = callPackage ../development/python-modules/fitfile { };
 
   fivem-api = callPackage ../development/python-modules/fivem-api { };
