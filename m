From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.win-inet-pton: init at 0-unstable-2019-02-19
Date: Thu, 18 Apr 2024 01:32:16 +0000
Message-ID: <304943.patch.99d4cc70557c@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943/commits/99d4cc70557c2b31d06c19f2511e1de0712999bb
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/win-inet-pton/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/win-inet-pton/default.nix

diff --git a/pkgs/development/python-modules/win-inet-pton/default.nix b/pkgs/development/python-modules/win-inet-pton/default.nix
new file mode 100644
index 000000000000..98bd7353674c
--- /dev/null
+++ b/pkgs/development/python-modules/win-inet-pton/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage {
+  pname = "win-inet-pton";
+  version = "0-unstable-2019-02-19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hickeroar";
+    repo = "win_inet_pton";
+    rev = "57e35581c4b2c25650d931fe6d4b6c80cbb7fd27";
+    hash = "sha256-dxrzQ6Nj4pR5WNc+RVDlA8ba7mvfBW5qB4i6Ai1gM2c=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = ["win_inet_pton"];
+
+  meta = with lib; {
+    description = "Native inet_pton and inet_ntop implementation for Python on Windows";
+    homepage = "https://github.com/hickeroar/win_inet_pton";
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [vinnymeller];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21d881d64262..579d0f5c273b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16858,6 +16858,8 @@ self: super: with self; {
 
   willow = callPackage ../development/python-modules/willow { };
 
+  win-inet-pton = callPackage ../development/python-modules/win-inet-pton { };
+
   winacl = callPackage ../development/python-modules/winacl { };
 
   winsspi = callPackage ../development/python-modules/winsspi { };
