From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immich: allow overriding of sourcesJSON
Date: Sat, 01 Mar 2025 16:26:00 +0000
Message-ID: <386137.patch.4ce5a8362356@nixpkgs.nixlore.dev>
In-Reply-To: <386137@nixpkgs.nixlore.dev>
References: <386137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386137/commits/4ce5a83623568b4ae5878f38969d60d021edc761
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 4336605c0d27..d510b4f278b6 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -31,10 +31,11 @@
   perl,
   pixman,
   vips,
+  sourcesJSON ? ./sources.json,
 }:
 let
   buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
-  sources = lib.importJSON ./sources.json;
+  sources = lib.importJSON sourcesJSON;
   inherit (sources) version;
 
   buildLock = {
