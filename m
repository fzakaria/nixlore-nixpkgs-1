From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] add config.meta.doc in allowed references
Date: Tue, 20 May 2025 14:26:07 +0000
Message-ID: <409083.patch.63d566f3a3c4@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/63d566f3a3c4500cb26a9121d33f54313ab09387
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 5e9cfba96711..e386013e4b91 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -173,7 +173,7 @@ rec {
         nativeBuildInputs = [ buildPackages.nixos-render-docs ];
         inputs = sourceFilesBySuffices ./. [ ".md" ];
         meta.description = "The NixOS manual in HTML format";
-        # allowedReferences = [ "out" ];
+        allowedReferences = [ "out" ] ++ (map (p: "${p.value}") config.meta.doc);
       }
       ''
         # Generate the HTML manual.
