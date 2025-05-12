From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] release.nix: eval and build ocamlPackages
Date: Mon, 12 May 2025 19:53:46 +0000
Message-ID: <406555.patch.b32b1dc15cb9@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555/commits/b32b1dc15cb950995c3a2412daa079a53b89803f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval of ocamlPackages was broken, let's enable it to be checked by ci
---
 pkgs/top-level/release.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index c7d5252f4966..6e7cd8b248ac 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -397,9 +397,6 @@ let
           "aarch64-linux"
         ];
 
-        # Fails CI in its current state
-        ocamlPackages = { };
-
         pkgsRocm = pkgs.rocmPackages.meta.release-packagePlatforms;
       };
       mapTestOn-packages = if attrNamesOnly then packageJobs else mapTestOn packageJobs;
