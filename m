From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyx: python 3.11 compat fix
Date: Tue, 19 Dec 2023 22:03:40 +0000
Message-ID: <275518.patch.883bf7ba7916@nixpkgs.nixlore.dev>
In-Reply-To: <275518@nixpkgs.nixlore.dev>
References: <275518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275518/commits/883bf7ba79160d2c2c36cf7bbd7b9bdc514bd8ac
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an error where nyx would fail displaying some views with

AttributeError: module 'inspect' has no attribute 'getargspec'. Did you mean: 'getargs'?
---
 pkgs/tools/networking/nyx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/nyx/default.nix b/pkgs/tools/networking/nyx/default.nix
index 844d692425b9..abbab8780acc 100644
--- a/pkgs/tools/networking/nyx/default.nix
+++ b/pkgs/tools/networking/nyx/default.nix
@@ -13,6 +13,11 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [ stem ];
 
+  postPatch = ''
+    # py 3.11 compat fix https://github.com/torproject/nyx/issues/63#issuecomment-1557355542
+    find -type f -exec sed -i 's/getargspec/getfullargspec/g' {} \;
+  '';
+
   # ./run_tests.py returns `TypeError: testFailure() takes exactly 1 argument`
   doCheck = false;
 
