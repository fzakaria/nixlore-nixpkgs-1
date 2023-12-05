From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dvc-with-remotes: Use toPythonApplication optional-dependencies instead of .override with enable options
Date: Tue, 05 Dec 2023 02:21:20 +0000
Message-ID: <272179.patch.8b74ddf60831@nixpkgs.nixlore.dev>
In-Reply-To: <272179@nixpkgs.nixlore.dev>
References: <272179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272179/commits/8b74ddf608315e72b66d0278150491f197bd9bcc
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 913763e8c423..eae34bf3e785 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4966,10 +4966,7 @@ with pkgs;
   dvc = with python3.pkgs; toPythonApplication dvc;
 
   dvc-with-remotes = dvc.override {
-    enableGoogle = true;
-    enableAWS = true;
-    enableAzure = true;
-    enableSSH = true;
+    optional-dependencies = [ "gs" "s3" "azure" "ssh" ];
   };
 
   dynamic-colors = callPackage ../tools/misc/dynamic-colors { };
