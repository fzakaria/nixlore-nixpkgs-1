From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.asyncpraw: init at 7.8.1 https://github.com/praw-dev/asyncpraw/blob/master/CHANGES.rst\#781-20241221
Date: Sat, 03 May 2025 14:52:41 +0000
Message-ID: <403929.patch.504bb7135483@nixpkgs.nixlore.dev>
In-Reply-To: <403929@nixpkgs.nixlore.dev>
References: <403929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403929/commits/504bb7135483f2289d9ddfcff424e409730da17d
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncpraw/default.nix      | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncpraw/default.nix

diff --git a/pkgs/development/python-modules/asyncpraw/default.nix b/pkgs/development/python-modules/asyncpraw/default.nix
new file mode 100644
index 000000000000..5435eb099e46
--- /dev/null
+++ b/pkgs/development/python-modules/asyncpraw/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  aiofiles,
+  aiohttp,
+  aiosqlite,
+  asyncprawcore,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  mock,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-vcr,
+  pythonOlder,
+  requests-toolbelt,
+  update-checker,
+  vcrpy,
+}:
+
+buildPythonPackage rec {
+  pname = "asyncpraw";
+  version = "7.8.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "praw-dev";
+    repo = "asyncpraw";
+    tag = "v${version}";
+    hash = "sha256-glWAQoUjMFbjU3C4+MGuRGSGJS9mun15+6udMPCf9nU=";
+  };
+
+  pythonRelaxDeps = [ "aiosqlite" ];
+
+  # 'aiosqlite' is also checked when building the wheel
+  pypaBuildFlags = [ "--skip-dependency-check" ];
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    aiofiles
+    aiohttp
+    aiosqlite
+    asyncprawcore
+    mock
+    update-checker
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-vcr
+    vcrpy
+    requests-toolbelt
+  ];
+
+  disabledTestPaths = [
+    # Ignored due to error with request cannot pickle 'BufferedReader' instances
+    # Upstream issue: https://github.com/kevin1024/vcrpy/issues/737
+    "tests/integration/models/reddit/test_emoji.py"
+    "tests/integration/models/reddit/test_submission.py"
+    "tests/integration/models/reddit/test_subreddit.py"
+    "tests/integration/models/reddit/test_widgets.py"
+    "tests/integration/models/reddit/test_wikipage.py"
+  ];
+
+  pythonImportsCheck = [ "asyncpraw" ];
+
+  meta = {
+    description = "Asynchronous Python Reddit API Wrapper";
+    homepage = "https://asyncpraw.readthedocs.io/";
+    changelog = "https://github.com/praw-dev/asyncpraw/blob/v${version}/CHANGES.rst";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b7690485257..0b99befc6c71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1020,6 +1020,8 @@ self: super: with self; {
 
   asyncpg = callPackage ../development/python-modules/asyncpg { };
 
+  asyncpraw = callPackage ../development/python-modules/asyncpraw { };
+
   asyncprawcore = callPackage ../development/python-modules/asyncprawcore { };
 
   asyncserial = callPackage ../development/python-modules/asyncserial { };
