From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tmdbsimple: init at 2.9.2-unstable-2025-01-07
Date: Mon, 16 Jun 2025 16:16:03 +0000
Message-ID: <417272.patch.e5fe9cc5ac70@nixpkgs.nixlore.dev>
In-Reply-To: <417272@nixpkgs.nixlore.dev>
References: <417272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417272/commits/e5fe9cc5ac7025dc75136dbab3c1ac7abfb5ecfd
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tmdbsimple/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/tmdbsimple/default.nix

diff --git a/pkgs/development/python-modules/tmdbsimple/default.nix b/pkgs/development/python-modules/tmdbsimple/default.nix
new file mode 100644
index 000000000000..d629e66ac1ce
--- /dev/null
+++ b/pkgs/development/python-modules/tmdbsimple/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+}:
+
+buildPythonPackage {
+  pname = "tmdbsimple";
+  version = "2.9.2-unstable-2025-01-07";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "celiao";
+    repo = "tmdbsimple";
+    rev = "0b3359f7bab3ade391b2e5de964ed115b00984a6";
+    hash = "sha256-usyL2lHSJwvPnWncI3K+yTmeU5DN1AkRzHC5nFh3vxs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "tmdbsimple" ];
+
+  # The tests require an internet connection and an API key
+  doCheck = false;
+
+  meta = {
+    description = "Wrapper for The Movie Database API v3";
+    homepage = "https://github.com/celiao/tmdbsimple";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 366ee388f55b..b2a639418e10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17722,6 +17722,8 @@ self: super: with self; {
 
   tmb = callPackage ../development/python-modules/tmb { };
 
+  tmdbsimple = callPackage ../development/python-modules/tmdbsimple { };
+
   tnefparse = callPackage ../development/python-modules/tnefparse { };
 
   todoist = callPackage ../development/python-modules/todoist { };
