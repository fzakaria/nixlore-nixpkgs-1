From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.rpyc4: remove
Date: Thu, 12 Sep 2024 14:16:27 +0000
Message-ID: <341388.patch.6595e8bc5792@nixpkgs.nixlore.dev>
In-Reply-To: <341388@nixpkgs.nixlore.dev>
References: <341388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341388/commits/6595e8bc57926edc2f482c49da5cb2ec7bdcab9e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rpyc4/default.nix          | 69 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/rpyc4/default.nix

diff --git a/pkgs/development/python-modules/rpyc4/default.nix b/pkgs/development/python-modules/rpyc4/default.nix
deleted file mode 100644
index 09842a0045d6..000000000000
--- a/pkgs/development/python-modules/rpyc4/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  hatchling,
-  plumbum,
-  pytestCheckHook,
-  pythonOlder,
-  pythonAtLeast,
-}:
-
-buildPythonPackage rec {
-  pname = "rpyc4";
-  # Pinned version for linien, see also:
-  # https://github.com/linien-org/pyrp3/pull/10#discussion_r1302816237
-  version = "4.1.5";
-  format = "pyproject";
-
-  # Since this is an outdated version, upstream might have fixed the
-  # compatibility issues with Python3.12, but we can't enjoy them yet.
-  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
-
-  src = fetchFromGitHub {
-    owner = "tomerfiliba";
-    repo = "rpyc";
-    rev = version;
-    hash = "sha256-8NOcXZDR3w0TNj1+LZ7lzQAt7yDgspjOp2zk1bsbVls=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-    hatchling
-  ];
-
-  propagatedBuildInputs = [ plumbum ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    # Disable tests that requires network access
-    "test_api"
-    "test_close_timeout"
-    "test_deploy"
-    "test_listing"
-    "test_pruning"
-    "test_rpyc"
-    # Test is outdated
-    # ssl.SSLError: [SSL: NO_CIPHERS_AVAILABLE] no ciphers available (_ssl.c:997)
-    "test_ssl_conenction"
-  ];
-  disabledTestPaths = [
-    "tests/test_ssh.py"
-    "tests/test_teleportation.py"
-  ];
-
-  pythonImportsCheck = [ "rpyc" ];
-
-  doCheck = !stdenv.isDarwin;
-
-  meta = with lib; {
-    description = "Remote Python Call (RPyC), a transparent and symmetric RPC library";
-    homepage = "https://rpyc.readthedocs.org";
-    changelog = "https://github.com/tomerfiliba-org/rpyc/blob/${version}/CHANGELOG.rst";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 097cdd400a68..43bf261e48b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13706,8 +13706,6 @@ self: super: with self; {
 
   rpyc = callPackage ../development/python-modules/rpyc { };
 
-  rpyc4 = callPackage ../development/python-modules/rpyc4 { };
-
   rq = callPackage ../development/python-modules/rq {
     redis-server = pkgs.redis;
   };
