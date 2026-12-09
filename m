From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/35] cosmic-bg: patch fhs path in new default configurations
Date: Wed, 09 Dec 2026 11:20:56 +0000
Message-ID: <599787.patch.812c9b1bb3cb@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/812c9b1bb3cbd2bcd63d3b08ae00e0e8f59c13a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ce8b8c3ebf697e53016432b9f8e0723c08ba1ca)
---
 pkgs/by-name/co/cosmic-bg/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index 991ddef3f1f1..0dacf542dccf 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -25,9 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace config/src/lib.rs data/v1/all \
+    substituteInPlace config/src/lib.rs data/v1/all data/dark/v1/all \
       --replace-fail '/usr/share/backgrounds/cosmic/system76-cosmic-dark.png' \
       "${cosmic-theme-bundles}/share/backgrounds/cosmic/system76-cosmic-dark.png"
+    substituteInPlace data/light/v1/all \
+      --replace-fail '/usr/share/backgrounds/cosmic/system76-cosmic-light.png' \
+      "${cosmic-theme-bundles}/share/backgrounds/cosmic/system76-cosmic-light.png"
   '';
 
   cargoHash = "sha256-ZMuBFfNzzj4Tr+MBxQ+mBU0VGi3NdJ+o2RlmW3yrGXo=";
