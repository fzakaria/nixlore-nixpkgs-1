From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.python-neutronclient: 11.3.1 -> 11.4.0
Date: Fri, 17 Jan 2025 15:05:52 +0000
Message-ID: <374569.patch.a928950a9f8f@nixpkgs.nixlore.dev>
In-Reply-To: <374569@nixpkgs.nixlore.dev>
References: <374569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374569/commits/a928950a9f8f2692d60eea1065f529090e29d037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-neutronclient/default.nix          | 10 ++------
 .../python-neutronclient/python-3.12.diff     | 23 -------------------
 2 files changed, 2 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-neutronclient/python-3.12.diff

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
index 210a06acc4ab..9aad7913c8d8 100644
--- a/pkgs/development/python-modules/python-neutronclient/default.nix
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -35,20 +35,14 @@
 
 buildPythonPackage rec {
   pname = "python-neutronclient";
-  version = "11.3.1";
+  version = "11.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-U82ZI/Q6OwdypA41YfdGVa3IA4+QJhqz3gW2IR0S7cs=";
+    hash = "sha256-h0Ehk2Lkv5wuQ/LmyuTUmR7Y+d+QY/Q0CKC2WLA9YuI=";
   };
 
-  patches = [
-    # fix wheel metadata to support python 3.12
-    # based on https://github.com/openstack/python-neutronclient/commit/f882f1ddb60bcd77096eb8a74e9e86d10723e8be
-    ./python-3.12.diff
-  ];
-
   build-system = [
     setuptools
     pbr
diff --git a/pkgs/development/python-modules/python-neutronclient/python-3.12.diff b/pkgs/development/python-modules/python-neutronclient/python-3.12.diff
deleted file mode 100644
index 2ff78436737e..000000000000
--- a/pkgs/development/python-modules/python-neutronclient/python-3.12.diff
+++ /dev/null
@@ -1,23 +0,0 @@
---- a/setup.cfg	2024-12-25 04:00:53.429397282 +0100
-+++ b/setup.cfg	2024-12-25 04:03:48.308447471 +0100
-@@ -6,7 +6,7 @@
- author = OpenStack Networking Project
- author_email = openstack-discuss@lists.openstack.org
- home_page = https://docs.openstack.org/python-neutronclient/latest/
--python_requires = >=3.8
-+python_requires = >=3.9
- classifier = 
- 	Environment :: OpenStack
- 	Intended Audience :: Developers
-@@ -18,8 +18,10 @@
- 	Programming Language :: Python :: Implementation :: CPython
- 	Programming Language :: Python :: 3 :: Only
- 	Programming Language :: Python :: 3
--	Programming Language :: Python :: 3.8
- 	Programming Language :: Python :: 3.9
-+	Programming Language :: Python :: 3.10
-+	Programming Language :: Python :: 3.11
-+	Programming Language :: Python :: 3.12
- 
- [files]
- packages = 
