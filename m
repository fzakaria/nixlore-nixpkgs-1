From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.uuid6: init at 2024.1.12
Date: Wed, 13 Mar 2024 11:10:57 +0000
Message-ID: <295583.patch.f9749e6cc6b9@nixpkgs.nixlore.dev>
In-Reply-To: <295583@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583/commits/f9749e6cc6b9c5829057fef2458c708f01939392
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uuid6/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/uuid6/default.nix

diff --git a/pkgs/development/python-modules/uuid6/default.nix b/pkgs/development/python-modules/uuid6/default.nix
new file mode 100644
index 000000000000..9f57fbfa7396
--- /dev/null
+++ b/pkgs/development/python-modules/uuid6/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  version = "2024.1.12";
+  pname = "uuid6";
+  disabled = pythonOlder "3.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7Qr7OpcwV1dfmIMgG67+QCeHyl4R4dJON3GQ8MQ/GZM=";
+  };
+
+  buildInputs = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "uuid6"
+  ];
+
+  meta = with lib; {
+    description = "New time-based UUID formats which are suited for use as a database key";
+    homepage = "https://github.com/oittaa/uuid6-python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0e8f2b8f41e..1c61ce6736c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16144,6 +16144,8 @@ self: super: with self; {
 
   uuid = callPackage ../development/python-modules/uuid { };
 
+  uuid6 = callPackage ../development/python-modules/uuid6 { };
+
   uvcclient = callPackage ../development/python-modules/uvcclient { };
 
   uvicorn = callPackage ../development/python-modules/uvicorn { };
