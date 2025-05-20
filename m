From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurehound: disable on darwin
Date: Tue, 20 May 2025 06:39:08 +0000
Message-ID: <408961.patch.973ba91345d3@nixpkgs.nixlore.dev>
In-Reply-To: <408961@nixpkgs.nixlore.dev>
References: <408961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408961/commits/973ba91345d3ada065e6b7ec3a9185f3213268a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9709f944d6526ad6981c0ab99d960fa62ac34b8)
---
 pkgs/by-name/az/azurehound/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index 4f33e7fff921..a2ec96104bb7 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
@@ -37,5 +38,6 @@ buildGoModule rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "azurehound";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
