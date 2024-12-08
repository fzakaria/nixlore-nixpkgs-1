From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.http-tools: init at 5.0.0
Date: Sun, 08 Dec 2024 01:58:31 +0000
Message-ID: <363017.patch.5922530cf9fb@nixpkgs.nixlore.dev>
In-Reply-To: <363017@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017/commits/5922530cf9fb9feb66331cccbf428917322f1d6e
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/http-tools/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/http-tools/default.nix

diff --git a/pkgs/development/python-modules/http-tools/default.nix b/pkgs/development/python-modules/http-tools/default.nix
new file mode 100644
index 000000000000..004362129a4d
--- /dev/null
+++ b/pkgs/development/python-modules/http-tools/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+
+  mitmproxy,
+  markupsafe,
+}:
+
+buildPythonPackage rec {
+  pname = "http-tools";
+  version = "5.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MobSF";
+    repo = "httptools";
+    rev = "refs/tags/${version}";
+    hash = "sha256-TmAhxdMgqRtA4j269IqYl23BQCuNSR/mi07WVmkjfZU=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    mitmproxy
+    markupsafe
+  ];
+
+  pythonRelaxDeps = [ "mitmproxy" ];
+
+  pythonImportsCheck = [ "http_tools" ];
+
+  meta = {
+    description = "httptools helps you to capture, repeat and live intercept HTTP requests with scripting capabilities";
+    homepage = "https://github.com/MobSF/httptools";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ffbf9c44f0a..b5ae64eb2c51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6196,6 +6196,8 @@ self: super: with self; {
 
   httpsig = callPackage ../development/python-modules/httpsig { };
 
+  http-tools = callPackage ../development/python-modules/http-tools { };
+
   httptools = callPackage ../development/python-modules/httptools { };
 
   httpx = callPackage ../development/python-modules/httpx { };
