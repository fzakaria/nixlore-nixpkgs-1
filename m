From: =?utf-8?q?Martin_Ha=CC=88cker?= <mhaecker@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpn-slice: fix script startup with python > 3.11, modernize a little
Date: Wed, 26 Feb 2025 19:19:24 +0000
Message-ID: <385356.patch.6a544936b36d@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356/commits/6a544936b36d8859c80648328803a3f632de9fb1
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.12 removed distutils from the standard library, on which
vpn-slice depends as a fallback if setuptools is not available.

In testing I tried adding distutils to nativeBuildInputs of buildInputs,
but neithe worked (not sure why, this should not be needed at runtime,
but is probably an interaction with buildPythonApplication).
---
 pkgs/tools/networking/vpn-slice/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
index ea23ece8b5de..2d0c25c578fc 100644
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ b/pkgs/tools/networking/vpn-slice/default.nix
@@ -13,10 +13,11 @@
 buildPythonApplication rec {
   pname = "vpn-slice";
   version = "0.16.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dlenski";
-    repo = pname;
+    repo = "vpn-slice";
     rev = "v${version}";
     sha256 = "sha256-T6VULLNRLWO4OcAsuTmhty6H4EhinyxQSg0dfv2DUJs=";
   };
@@ -24,15 +25,20 @@ buildPythonApplication rec {
   postPatch =
     lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace vpn_slice/mac.py \
-        --replace "'/sbin/route'" "'${unixtools.route}/bin/route'"
+        --replace-fail "'/sbin/route'" "'${unixtools.route}/bin/route'"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       substituteInPlace vpn_slice/linux.py \
-        --replace "'/sbin/ip'" "'${iproute2}/bin/ip'" \
-        --replace "'/sbin/iptables'" "'${iptables}/bin/iptables'"
+        --replace-fail "'/sbin/ip'" "'${iproute2}/bin/ip'" \
+        --replace-fail "'/sbin/iptables'" "'${iptables}/bin/iptables'"
     '';
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    setuptools # can be removed with next package update, upstream no longer has a dependency on distutils
     setproctitle
     dnspython
   ];
