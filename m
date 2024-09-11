From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] pythonPackages.pyroute2: include version with package
Date: Wed, 11 Sep 2024 07:39:54 +0000
Message-ID: <341158.patch.2e8b63203b69@nixpkgs.nixlore.dev>
In-Reply-To: <341158@nixpkgs.nixlore.dev>
References: <341158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341158/commits/2e8b63203b69c1bd17b417dd4b1d1d37a8fb4675
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some programs/libraries want to check the version of pyroute2 to ensure
compatibility. We can ensure pyroute2 knows of its version by using a
make target they have for populating this information.
---
 pkgs/development/python-modules/pyroute2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyroute2/default.nix b/pkgs/development/python-modules/pyroute2/default.nix
index 4f94e2ce63fe..4860c6e0d264 100644
--- a/pkgs/development/python-modules/pyroute2/default.nix
+++ b/pkgs/development/python-modules/pyroute2/default.nix
@@ -41,6 +41,11 @@ buildPythonPackage rec {
     "pyroute2.protocols"
   ];
 
+  postPatch = ''
+    patchShebangs util
+    make VERSION
+  '';
+
   meta = with lib; {
     description = "Python Netlink library";
     homepage = "https://github.com/svinota/pyroute2";
