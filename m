From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] kanidm: pin updatescript to version tags
Date: Thu, 22 Aug 2024 12:16:13 +0000
Message-ID: <336528.patch.33afc30f2721@nixpkgs.nixlore.dev>
In-Reply-To: <336528@nixpkgs.nixlore.dev>
References: <336528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336528/commits/33afc30f272133683f5211a3c5910d0a304ad24f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32679fbfedf611a878c95b66d1ee8664c9615739)
---
 pkgs/by-name/ka/kanidm/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index 62c076967f6c..55130c470834 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -89,7 +89,13 @@ rustPlatform.buildRustPackage rec {
       inherit (nixosTests) kanidm;
     };
 
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { 
+      # avoid spurious releases and tags such as "debs"
+      extraArgs = [
+        "-vr"
+        "v(.*)"
+      ];
+    };
   };
 
   meta = with lib; {
