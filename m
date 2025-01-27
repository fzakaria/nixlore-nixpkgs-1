From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] scons: provide distutils
Date: Mon, 27 Jan 2025 09:03:57 +0000
Message-ID: <377253.patch.5d1579d2b392@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/5d1579d2b3927bf84f74407a3177f4ffa8b2b872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scons/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/scons/package.nix b/pkgs/by-name/sc/scons/package.nix
index 14d5e993ba35..3f5c39877a11 100644
--- a/pkgs/by-name/sc/scons/package.nix
+++ b/pkgs/by-name/sc/scons/package.nix
@@ -31,6 +31,10 @@ python3Packages.buildPythonApplication rec {
     python3Packages.setuptools
   ];
 
+  dependencies = [
+    python3Packages.distutils
+  ];
+
   setupHook = ./setup-hook.sh;
 
   passthru = {
