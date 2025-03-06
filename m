From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Thu, 06 Mar 2025 09:52:50 +0000
Message-ID: <387549.patch.446ecbe14e52@nixpkgs.nixlore.dev>
In-Reply-To: <387549@nixpkgs.nixlore.dev>
References: <387549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387549/commits/446ecbe14e524a72f8e90fb440d8937edbb0fbba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  3 ++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isobiscuit/package.nix

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
new file mode 100644
index 000000000000..2c10690418a6
--- /dev/null
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, python3Packages, ... }:
+
+buildPythonPackage rec {
+  pname = "isobiscuit";
+  version = "0.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mjd2zks63d16hdcpj1dn85p44vx9xd8b4zyalgzbn0nj82223wn";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    grpcio
+    grpcio-tools
+    pyyaml
+    colorama
+    poetry-core
+  ];
+
+  meta = with lib; {
+    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ TrollMii ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b94faf6e4062..e2ff61057314 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,7 +964,8 @@ with pkgs;
   };
 
   alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
-  isobiscuit = callPackage ../tools/virtualization/isobiscuit { };
+
+  isobiscuit = callPackage ../by-name/is/isobiscuit/package.nix { };
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
