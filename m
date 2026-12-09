From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/35] cosmic-bg: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:24 +0000
Message-ID: <599787.patch.661c9062c6be@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/661c9062c6beb05eda2c4544f01700f689f2be80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112024.oyZkjhw9rEmb9cVKp6QOE05T99MSXa6x2_8CJo387yQ@z>

Diff: https://github.com/pop-os/cosmic-bg/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 605c356df15cb2bdae71840f16ddf68e4eacb54f)
---
 pkgs/by-name/co/cosmic-bg/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index c88bc020ef75..e2d043f66410 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -14,23 +14,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-bg";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-bg";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-2063pSK24ECubbXcPlf+tjVocA36d9yfD4nOsapSp+8=";
+    hash = "sha256-wWS77EfEmtYHHVaQq7VbZ2UxCvcySUb/Ud1RRExxIpA=";
   };
 
   postPatch = ''
     substituteInPlace config/src/lib.rs data/v1/all \
-      --replace-fail '/usr/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg' \
-      "${cosmic-wallpapers}/share/backgrounds/cosmic/orion_nebula_nasa_heic0601a.jpg"
+      --replace-fail '/usr/share/backgrounds/cosmic/system76-cosmic-dark.png' \
+      "${cosmic-wallpapers}/share/backgrounds/cosmic/system76-cosmic-dark.png"
   '';
 
-  cargoHash = "sha256-8g0JKXZu+SLph1SwvaoOQKvtjNIfc66tz9+bO5VnkHw=";
+  cargoHash = "sha256-ZMuBFfNzzj4Tr+MBxQ+mBU0VGi3NdJ+o2RlmW3yrGXo=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
