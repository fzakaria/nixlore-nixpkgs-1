From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.rocketchat-api: init at 1.32.0
Date: Tue, 06 Aug 2024 10:34:00 +0000
Message-ID: <332686.patch.fa92b69b225d@nixpkgs.nixlore.dev>
In-Reply-To: <332686@nixpkgs.nixlore.dev>
References: <332686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332686/commits/fa92b69b225d034241ef6cd8390c1064eb01331a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rocketchat-api/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/rocketchat-api/default.nix

diff --git a/pkgs/development/python-modules/rocketchat-api/default.nix b/pkgs/development/python-modules/rocketchat-api/default.nix
new file mode 100644
index 000000000000..4593f30b8db2
--- /dev/null
+++ b/pkgs/development/python-modules/rocketchat-api/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  packaging,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "rocketchat-api";
+  version = "1.32.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jadolg";
+    repo = "rocketchat_API";
+    rev = "refs/tags/${version}";
+    hash = "sha256-mzcesoBU8sOznAgvi2u8NsUheyLXPZuyIkGghbc556c=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    packaging
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "rocketchat_API"
+    "rocketchat_API.APIExceptions"
+    "rocketchat_API.APISections"
+  ];
+
+  # requires running a Rocket.Chat server
+  doCheck = false;
+
+  meta = {
+    description = "Python API wrapper for Rocket.Chat";
+    homepage = "https://github.com/jadolg/rocketchat_API";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfdfa4b49f77..9e2a1f76940d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13762,6 +13762,8 @@ self: super: with self; {
 
   rocket-errbot = callPackage ../development/python-modules/rocket-errbot { };
 
+  rocketchat-api = callPackage ../development/python-modules/rocketchat-api { };
+
   roku = callPackage ../development/python-modules/roku { };
 
   rokuecp = callPackage ../development/python-modules/rokuecp { };
