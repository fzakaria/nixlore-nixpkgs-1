From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlmc: init at 1.0.0
Date: Sun, 12 May 2024 15:23:21 +0000
Message-ID: <311088.patch.b2af5ee152b4@nixpkgs.nixlore.dev>
In-Reply-To: <311088@nixpkgs.nixlore.dev>
References: <311088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311088/commits/b2af5ee152b41b496b355c8c9c65ebb1e56769e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to check URLs of a domain for SQL injections

https://github.com/malvads/sqlmc
---
 pkgs/by-name/sq/sqlmc/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlmc/package.nix

diff --git a/pkgs/by-name/sq/sqlmc/package.nix b/pkgs/by-name/sq/sqlmc/package.nix
new file mode 100644
index 000000000000..995ab820543b
--- /dev/null
+++ b/pkgs/by-name/sq/sqlmc/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sqlmc";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "malvads";
+    repo = "sqlmc";
+    rev = "refs/tags/${version}";
+    hash = "sha256-VJSOOCFqDPTh7PoumAQqt+tdR05uGe/xTwxcJAAe//k=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [ setuptools ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    aiohttp
+    aiosignal
+    attrs
+    beautifulsoup4
+    frozenlist
+    idna
+    multidict
+    pyfiglet
+    soupsieve
+    tabulate
+    yarl
+  ];
+
+  pythonImportsCheck = [ "sqlmc" ];
+
+  meta = with lib; {
+    description = "Tool to check URLs of a domain for SQL injections";
+    homepage = "https://github.com/malvads/sqlmc";
+    changelog = "https://github.com/malvads/sqlmc/releases/tag/${version}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "sqlmc";
+  };
+}
