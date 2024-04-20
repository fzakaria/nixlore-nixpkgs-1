From: "Krisztian Szabo" <thenonameguy24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik: support aarch64-darwin platform
Date: Sat, 20 Apr 2024 13:55:55 +0000
Message-ID: <305559.patch.c8e0d1a11eb2@nixpkgs.nixlore.dev>
In-Reply-To: <305559@nixpkgs.nixlore.dev>
References: <305559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305559/commits/c8e0d1a11eb2abd28d23f366ac607f90256e3ff2
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 9f8299e985ce..6be38adb8b5f 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -25,7 +25,10 @@ let
     changelog = "https://github.com/goauthentik/authentik/releases/tag/version%2F${version}";
     homepage = "https://goauthentik.io/";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ [
+      # "x86_64-darwin" # TODO: fix build
+      "aarch64-darwin"
+    ];
     maintainers = with maintainers; [ jvanbruegge ];
   };
 
@@ -159,7 +162,8 @@ let
             --replace-fail 'dumb-init = "*"' "" \
             --replace-fail 'djangorestframework-guardian' 'djangorestframework-guardian2' \
             --replace-fail 'version = "4.9.4"' 'version = "*"' \
-            --replace-fail 'version = "<2"' 'version = "*"'
+            --replace-fail 'version = "<2"' 'version = "*"' \
+            --replace-fail '{ version = "5.0.0", platform = "darwin" }' '{ version = "*", platform = "darwin" }'
           substituteInPlace authentik/stages/email/utils.py \
             --replace-fail 'web/' '${webui}/'
         '';
