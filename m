From: "Jake Cleary" <shout@jakecleary.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] raycast: fix path to pkg in passthru.updateScript
Date: Mon, 04 Nov 2024 15:55:25 +0000
Message-ID: <353663.patch.5cdd60e34ce1@nixpkgs.nixlore.dev>
In-Reply-To: <353663@nixpkgs.nixlore.dev>
References: <353663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353663/commits/5cdd60e34ce1bca60bee361314f79bd9b4425fee
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92ffc052dab92c933534dc0f03b7f29d9224bbc6)
---
 pkgs/by-name/ra/raycast/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 794bae4acdfb..446aba06bf2e 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -47,7 +47,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     text = ''
       url=$(curl --silent "https://releases.raycast.com/releases/latest?build=universal")
       version=$(echo "$url" | jq -r '.version')
-      update-source-version raycast "$version" --file=./pkgs/os-specific/darwin/raycast/default.nix
+      update-source-version raycast "$version" --file=./pkgs/by-name/ra/raycast/package.nix
     '';
   });
 
