From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _5etools: drop
Date: Mon, 05 May 2025 08:28:13 +0000
Message-ID: <404309.patch.2a8e737a8a1b@nixpkgs.nixlore.dev>
In-Reply-To: <404309@nixpkgs.nixlore.dev>
References: <404309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404309/commits/2a8e737a8a1b21c076dff2926ec1e722c19923ef
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is in a questionable legal position,
with repos frequently being taken down to DMCA [1].

Hydra is also unable to build _5etools, see #219557.

While we could chase mirrors of the repository, that seems like a bad idea.

[1] https://github.com/5etools-mirror-1/5etools-mirror-1.github.io
---
 pkgs/by-name/_5/_5etools/package.nix | 20 --------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/_5/_5etools/package.nix

diff --git a/pkgs/by-name/_5/_5etools/package.nix b/pkgs/by-name/_5/_5etools/package.nix
deleted file mode 100644
index 1af299ce97ff..000000000000
--- a/pkgs/by-name/_5/_5etools/package.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ fetchFromGitHub, lib }:
-
-fetchFromGitHub rec {
-  pname = "5etools";
-  version = "1.175.2";
-
-  owner = "5etools-mirror-1";
-  repo = "5etools-mirror-1.github.io";
-  rev = "v${version}";
-  hash = "sha256-0+QjtcmKsfcSehvn4DChBhSVooy9wlqaSCgeAFgeL+w=";
-
-  meta = with lib; {
-    description = "Suite of browser-based tools for players and DMs of D&D 5e";
-    homepage = "https://5e.tools";
-    changelog = "https://github.com/5etools-mirror-1/5etools-mirror-1.github.io/releases/tag/v${version}";
-    license = [ licenses.mit ];
-    maintainers = with maintainers; [ urandom ];
-    hydraPlatforms = [ ]; # src tarball is 4.7G, unpackeed 4.8G, exceeds hydras output limit
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a134f3e95f00..2c7277928dee 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -224,6 +224,7 @@ mapAliases {
 
   ### _ ###
   _1password = lib.warnOnInstantiate "_1password has been renamed to _1password-cli to better follow upstream name usage" _1password-cli; # Added 2024-10-24
+  _5etools = throw "'_5etools' has been removed, as upstream is in a questionable legal position and the build was broken.";
   "7z2hashcat" =
     throw "'7z2hashcat' has been renamed to '_7z2hashcat' as the former isn't a valid variable name."; # Added 2024-11-27
 
