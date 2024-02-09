From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvswitch*: enable parallel tests and rechecking of failures
Date: Fri, 09 Feb 2024 04:39:14 +0000
Message-ID: <287368.patch.bb36c7a38d82@nixpkgs.nixlore.dev>
In-Reply-To: <287368@nixpkgs.nixlore.dev>
References: <287368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287368/commits/bb36c7a38d82ed9d7e8b08c2e75cbe928764e82c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing in parallel can allow openvswitch to build in minutes instead of
an hour.
---
 pkgs/os-specific/linux/openvswitch/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/openvswitch/generic.nix b/pkgs/os-specific/linux/openvswitch/generic.nix
index be4bc90fe428..70a005a3945d 100644
--- a/pkgs/os-specific/linux/openvswitch/generic.nix
+++ b/pkgs/os-specific/linux/openvswitch/generic.nix
@@ -94,6 +94,8 @@ in stdenv.mkDerivation rec {
 
   doCheck = true;
   preCheck = ''
+    export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
+    export RECHECK=yes
     patchShebangs tests/
   '';
 
