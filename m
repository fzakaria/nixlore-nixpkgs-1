From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lrclibapi: init at 0.3.1
Date: Mon, 13 Jan 2025 20:11:20 +0000
Message-ID: <373542.patch.85861a40e833@nixpkgs.nixlore.dev>
In-Reply-To: <373542@nixpkgs.nixlore.dev>
References: <373542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373542/commits/85861a40e83334427a4f88c8fdb974a179fa5880
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lrclibapi/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/lrclibapi/default.nix

diff --git a/pkgs/development/python-modules/lrclibapi/default.nix b/pkgs/development/python-modules/lrclibapi/default.nix
new file mode 100644
index 000000000000..f9866514548a
--- /dev/null
+++ b/pkgs/development/python-modules/lrclibapi/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  requests,
+  vcrpy,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "lrclibapi";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Dr-Blank";
+    repo = "lrclibapi";
+    tag = "v${version}";
+    hash = "sha256-K5wO3BexftnWe48loaW8TjySQvh2X+X3GSmG5qg+BGc=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "lrclib"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    vcrpy
+  ];
+
+  meta = {
+    homepage = "https://github.com/Dr-Blank/lrclibapi";
+    changelog = "https://github.com/Dr-Blank/lrclibapi/releases/tag/v${version}";
+    description = "Python wrapper for downloading synced lyrics from the lrclib.net api";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DataHearth ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e547fca55516..7d0778da8cd0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7713,6 +7713,8 @@ self: super: with self; {
 
   lrcalc-python = callPackage ../development/python-modules/lrcalc-python { };
 
+  lrclibapi = callPackage ../development/python-modules/lrclibapi { };
+
   lru-dict = callPackage ../development/python-modules/lru-dict { };
 
   lsassy = callPackage ../development/python-modules/lsassy { };
