From: "Bryan T. Richardson" <bryan@activeshadow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: include Python setuptools for tests
Date: Fri, 03 May 2024 20:28:19 +0000
Message-ID: <308880.patch.a4db457ffdeb@nixpkgs.nixlore.dev>
In-Reply-To: <308880@nixpkgs.nixlore.dev>
References: <308880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308880/commits/a4db457ffdeb1eeaf138121eae0826aca991c5c1
X-GitHub-Login: activeshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes test(s) that fail with the following output:

```
2611: Pytest unit tests - Python3                     ok

ERROR: 2600 tests were run,
1 failed unexpectedly.
12 tests were skipped.

Please send 'tests/testsuite.log' and all information you think might help:

   To: <bugs@openvswitch.org>
   Subject: [openvswitch 3.3.0] testsuite: 2531 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below 'tests/testsuite.dir'.

Traceback (most recent call last):
  File "<string>", line 4, in <module>
ModuleNotFoundError: No module named 'pkg_resources'
```
---
 pkgs/by-name/op/openvswitch/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openvswitch/generic.nix b/pkgs/by-name/op/openvswitch/generic.nix
index dadccc1c3947..9833661ef5cd 100644
--- a/pkgs/by-name/op/openvswitch/generic.nix
+++ b/pkgs/by-name/op/openvswitch/generic.nix
@@ -112,6 +112,7 @@ stdenv.mkDerivation rec {
       netaddr
       pyparsing
       pytest
+      setuptools
     ]);
 
   passthru.updateScript = writeScript "ovs-update.nu" ''
