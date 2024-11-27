From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] factorio-mods: add pname
Date: Wed, 27 Nov 2024 22:20:56 +0000
Message-ID: <359692.patch.93cdd7735e18@nixpkgs.nixlore.dev>
In-Reply-To: <359692@nixpkgs.nixlore.dev>
References: <359692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359692/commits/93cdd7735e18d2a8a3e2ad27eeec04d9faad7900
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index b68cc921996e..f13f55b0ec3f 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -45,7 +45,7 @@ in
         inherit src;
 
         # Use the name of the zip, but endstrip ".zip" and possibly the querystring that gets left in by fetchurl
-        name = replaceStrings ["_"] ["-"] (if name != null then name else removeSuffix ".zip" (head (splitString "?" src.name)));
+        pname = replaceStrings ["_"] ["-"] (if name != null then name else removeSuffix ".zip" (head (splitString "?" src.name)));
 
         deps = deps ++ optionals allOptionalMods optionalDeps
                     ++ optionals allRecommendedMods recommendedDeps;
