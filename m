From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dnspython: disable network
Date: Tue, 19 Nov 2024 12:40:19 +0000
Message-ID: <357254.patch.2fe42ec2da6f@nixpkgs.nixlore.dev>
In-Reply-To: <357254@nixpkgs.nixlore.dev>
References: <357254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357254/commits/2fe42ec2da6fc604dc3a47f6f7c921c9431f01ad
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux builder don't have internet access by default and
the test suite detects that. Darwin usually builds without
a sandbox and has internet access. This leads to unpredictable
build failures, e.g. when IPv6 connectivity isn't available

Fixes #356803

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/dnspython/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index fa2a2565e916..f817d78437d4 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -60,6 +60,12 @@ buildPythonPackage rec {
     "test_misc_good_WKS_text"
   ];
 
+  # disable network on all builds (including darwin)
+  # see https://github.com/NixOS/nixpkgs/issues/356803
+  preCheck = ''
+    export NO_INTERNET=1
+  '';
+
   pythonImportsCheck = [ "dns" ];
 
   meta = with lib; {
