From: "Laurens Duijvesteijn" <git@duijf.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opnieuw: init at 3.0.0
Date: Thu, 11 Apr 2024 10:29:10 +0000
Message-ID: <303324.patch.b570c4dfde69@nixpkgs.nixlore.dev>
In-Reply-To: <303324@nixpkgs.nixlore.dev>
References: <303324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303324/commits/b570c4dfde6934240f9e177d0892a86181917c90
X-GitHub-Login: duijf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opnieuw/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/opnieuw/default.nix

diff --git a/pkgs/development/python-modules/opnieuw/default.nix b/pkgs/development/python-modules/opnieuw/default.nix
new file mode 100644
index 000000000000..7ca2d10d0e03
--- /dev/null
+++ b/pkgs/development/python-modules/opnieuw/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "opnieuw";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-BxhSz+AsL7lU3zw9tIL2R+Pxktb8NG2/UKPtEDJT+Qo=";
+  };
+
+  propagatedBuildInputs = [ typing-extensions ];
+
+  meta = with lib; {
+    description = "Python retrying library: One weird trick to make your code more reliable";
+    homepage = "https://github.com/channable/opnieuw";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      duijf
+      arianvp
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bae65926011a..7edb18435451 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9612,6 +9612,8 @@ self: super: with self; {
 
   openwrt-ubus-rpc = callPackage ../development/python-modules/openwrt-ubus-rpc { };
 
+  opnieuw = callPackage ../development/python-modules/opnieuw { };
+
   opower = callPackage ../development/python-modules/opower { };
 
   opsdroid-get-image-size = callPackage ../development/python-modules/opsdroid-get-image-size { };
