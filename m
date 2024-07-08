From: "Shahin Azad" <hi@shahinism.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: 3.99.0 -> 3.122.0
Date: Mon, 08 Jul 2024 11:59:35 +0000
Message-ID: <325527.patch.fa262929a3e3@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527/commits/fa262929a3e3598c55e00cedd2577414906b833f
X-GitHub-Login: shahinism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index d63bef2a0270..4aacc6d86901 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -15,7 +15,7 @@
 
 buildGoModule rec {
   pname = "pulumi";
-  version = "3.99.0";
+  version = "3.122.0";
 
   src = fetchFromGitHub {
     owner = pname;
@@ -131,7 +131,7 @@ buildGoModule rec {
       ''
         mkdir -p $out/bin
         makeWrapper ${pulumi}/bin/pulumi $out/bin/pulumi \
-          --suffix PATH : ${lib.makeSearchPath "bin" (f pulumiPackages)}
+          --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib
       '';
   };
 
