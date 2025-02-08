From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.bpycv: don't ignore tests exit code
Date: Sat, 08 Feb 2025 17:01:07 +0000
Message-ID: <380403.patch.0e217d9a410d@nixpkgs.nixlore.dev>
In-Reply-To: <380403@nixpkgs.nixlore.dev>
References: <380403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380403/commits/0e217d9a410dec59cdfb34bf8ae848d236169612
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bpycv/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
index 923c4d0ced49..da2638fec459 100644
--- a/pkgs/development/python-modules/bpycv/default.nix
+++ b/pkgs/development/python-modules/bpycv/default.nix
@@ -48,7 +48,10 @@ buildPythonPackage rec {
           };
         }
         ''
-          ${blender.withPackages (ps: [ ps.bpycv ])}/bin/blender-wrapped -b -P ${./bpycv-test.py}
+          ${blender.withPackages (ps: [ ps.bpycv ])}/bin/blender-wrapped \
+            --background \
+            --python ${./bpycv-test.py} \
+            --python-exit-code 42
         '';
   };
 
