From: "Cameron Nemo" <cam@libnemo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: fix withPackages invocation
Date: Fri, 02 Aug 2024 03:08:58 +0000
Message-ID: <331660.patch.326a06703351@nixpkgs.nixlore.dev>
In-Reply-To: <331660@nixpkgs.nixlore.dev>
References: <331660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331660/commits/326a067033516229a145f1c722c72815967ee173
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-add PATH handling, which was removed without explanation.
Also add an end quote to the LD_LIBRARY_PATH line.
---
 pkgs/tools/admin/pulumi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 4aacc6d86901..9d715ea7edf9 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -131,7 +131,8 @@ buildGoModule rec {
       ''
         mkdir -p $out/bin
         makeWrapper ${pulumi}/bin/pulumi $out/bin/pulumi \
-          --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib
+          --suffix PATH : ${lib.makeBinPath (f pulumiPackages)} \
+          --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib"
       '';
   };
 
