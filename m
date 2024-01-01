From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 04:06:00 +0000
Message-ID: <278003.patch.a1e8b6808301@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/a1e8b68083010162212c956b9f21be977aa73668
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update default.nix

Update default.nix

Update default.nix

Update default.nix

Update python-packages.nix
---
 .../python-modules/pysqlite3/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysqlite3/default.nix

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
new file mode 100644
index 000000000000..16e9e82c607b
--- /dev/null
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, sqlite
+}:
+
+buildPythonPackage rec {
+  pname = "pysqlite3";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "coleifer";
+    repo = "pysqlite3";
+    rev = "${version}";
+    hash = "sha256-Ik//afKc7v1iBRGwOZrQbbMsHmdH5FptS9EAldhKRmk=";
+  };
+
+  buildInputs = [
+    sqlite
+  ];
+
+  postInstall = ''
+    rm -rf $out/${python.sitePackages}/tests
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/coleifer/pysqlite3";
+    description = "SQLite3 DB-API 2.0 driver from Python 3";
+    mainProgram = "pysqlite3";
+    maintainers = with maintainers; [ d3vil0p3r ];
+    license = licenses.zlib;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b3fbbeb286a..660af204a6e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11287,6 +11287,8 @@ self: super: with self; {
     inherit (pkgs) sqlcipher;
   };
 
+  pysqlite3 = callPackage ../development/python-modules/pysqlite3 { };
+
   pysqueezebox = callPackage ../development/python-modules/pysqueezebox { };
 
   pysrim = callPackage ../development/python-modules/pysrim { };
