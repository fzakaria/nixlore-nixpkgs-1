From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kandim: fix update script and limit to main package
Date: Thu, 21 Nov 2024 01:32:48 +0000
Message-ID: <357734.patch.efab2bbe79c1@nixpkgs.nixlore.dev>
In-Reply-To: <357734@nixpkgs.nixlore.dev>
References: <357734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357734/commits/efab2bbe79c1aed8a0492ce5a1b7a57fb4a44378
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/generic.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index 5c56898aae55..5bbf2a135eab 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -116,13 +116,17 @@ rustPlatform.buildRustPackage rec {
       inherit (nixosTests) kanidm kanidm-provisioning;
     };
 
-    updateScript = nix-update-script {
+    updateScript = lib.optionals (!enableSecretProvisioning) (nix-update-script {
       # avoid spurious releases and tags such as "debs"
       extraArgs = [
         "-vr"
         "v(.*)"
+        "--override-filename"
+        "pkgs/by-name/ka/kanidm/${
+          builtins.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor kanidm.version)
+        }.nix"
       ];
-    };
+    });
 
     inherit enableSecretProvisioning;
     withSecretProvisioning = kanidm.override { enableSecretProvisioning = true; };
