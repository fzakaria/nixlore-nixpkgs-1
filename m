From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.zhon: init at 2.0.2
Date: Sun, 18 Aug 2024 05:23:14 +0000
Message-ID: <335514.patch.bee9907b4bbf@nixpkgs.nixlore.dev>
In-Reply-To: <335514@nixpkgs.nixlore.dev>
References: <335514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335514/commits/bee9907b4bbfcbae413c8261dabf925057011324
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zhon/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/zhon/default.nix

diff --git a/pkgs/development/python-modules/zhon/default.nix b/pkgs/development/python-modules/zhon/default.nix
new file mode 100644
index 000000000000..8148503af317
--- /dev/null
+++ b/pkgs/development/python-modules/zhon/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "zhon";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tsroten";
+    repo = "zhon";
+    tag = "v${version}";
+    hash = "sha256-LFuEXu0IPJ6UFHhJKqQHp829wndNypmmhO0yZ1WEAXg=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "zhon" ];
+
+  meta = {
+    description = "Constants used in Chinese text processing";
+    homepage = "https://github.com/tsroten/zhon";
+    changelog = "https://github.com/tsroten/zhon/blob/${src.rev}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 628f6135a4bd..1638f886f3da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18822,6 +18822,8 @@ self: super: with self; {
 
   zha-quirks = callPackage ../development/python-modules/zha-quirks { };
 
+  zhon = callPackage ../development/python-modules/zhon { };
+
   ziafont = callPackage ../development/python-modules/ziafont { };
 
   ziamath = callPackage ../development/python-modules/ziamath { };
