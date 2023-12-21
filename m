From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvswitch*: enable RECHECK to rerun failed tests
Date: Thu, 21 Dec 2023 16:08:55 +0000
Message-ID: <275850.patch.0b871b9fc3df@nixpkgs.nixlore.dev>
In-Reply-To: <275850@nixpkgs.nixlore.dev>
References: <275850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275850/commits/0b871b9fc3dfa844ed2b2f07a104d20b8845fdb8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/openvswitch/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/openvswitch/generic.nix b/pkgs/os-specific/linux/openvswitch/generic.nix
index fc4386953f7d..ce800a7ba992 100644
--- a/pkgs/os-specific/linux/openvswitch/generic.nix
+++ b/pkgs/os-specific/linux/openvswitch/generic.nix
@@ -97,6 +97,7 @@ in stdenv.mkDerivation rec {
   doCheck = true;
   preCheck = ''
     export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
+    export RECHECK=yes
 
     patchShebangs tests/
   '';
