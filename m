From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchnextcloudapp: fix meta inheritance
Date: Sun, 27 Apr 2025 01:35:17 +0000
Message-ID: <402180.patch.b052fd58435b@nixpkgs.nixlore.dev>
In-Reply-To: <402180@nixpkgs.nixlore.dev>
References: <402180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402180/commits/b052fd58435b3564c2984210f212a5dc88ddf788
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another edge case of #400458.

Reported-by: jopejoe1 <jopejoe1@missing.ninja>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/build-support/fetchnextcloudapp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index ccc079b70204..31f35c0568d3 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -16,6 +16,7 @@
   description ? null,
   homepage ? null,
   maintainers ? [ ],
+  teams ? [ ],
   unpack ? false, # whether to use fetchzip rather than fetchurl
 }:
 applyPatches (
@@ -27,7 +28,7 @@ applyPatches (
         {
           license = lib.licenses.${license};
           longDescription = description;
-          inherit homepage maintainers;
+          inherit homepage maintainers teams;
         }
         // lib.optionalAttrs (description != null) {
           longDescription = description;
