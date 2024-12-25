From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.rq2: init at 2.0
Date: Wed, 25 Dec 2024 00:52:31 +0000
Message-ID: <368036.patch.b152e6256fec@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036/commits/b152e6256fecbd2f352fea83dc24965c31dcd627
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a separate package for the new major version (with breaking
changes) of rq. This is an intermediate fix to address netbox however
updating python3Packages.rq will likely also be a good idea soon-ish.
---
 pkgs/development/python-modules/rq/2.nix | 68 ++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix       |  4 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/rq/2.nix

diff --git a/pkgs/development/python-modules/rq/2.nix b/pkgs/development/python-modules/rq/2.nix
new file mode 100644
index 000000000000..acae0a1a8ebd
--- /dev/null
+++ b/pkgs/development/python-modules/rq/2.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  click,
+  redis,
+
+  # tests
+  psutil,
+  pytestCheckHook,
+  redis-server,
+  sentry-sdk,
+}:
+
+buildPythonPackage rec {
+  pname = "rq";
+  version = "2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "rq";
+    repo = "rq";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-J3ftABqm+5lH37LiBskEXOb6MszvDKO2271s+CEk0ls=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    redis
+  ];
+
+  nativeCheckInputs = [
+    psutil
+    pytestCheckHook
+    sentry-sdk
+  ];
+
+  preCheck = ''
+    PATH=$out/bin:$PATH
+    ${redis-server}/bin/redis-server &
+  '';
+
+  postCheck = ''
+    kill %%
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "rq" ];
+
+  meta = with lib; {
+    description = "Library for creating background jobs and processing them";
+    homepage = "https://github.com/nvie/rq/";
+    changelog = "https://github.com/rq/rq/releases/tag/v${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ mrmebelman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f9780d093da..5b0fa7b0b197 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14244,6 +14244,10 @@ self: super: with self; {
     redis-server = pkgs.redis;
   };
 
+  rq2 = callPackage ../development/python-modules/rq/2.nix {
+    redis-server = pkgs.redis;
+  };
+
   rsa = callPackage ../development/python-modules/rsa { };
 
   rsskey = callPackage ../development/python-modules/rsskey { };
