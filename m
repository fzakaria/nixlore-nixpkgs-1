From: "Barry Moore" <chiroptical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ex_doc: disable nix-update-script
Date: Thu, 02 Jan 2025 14:55:18 +0000
Message-ID: <370264.patch.0ce76d75325d@nixpkgs.nixlore.dev>
In-Reply-To: <370264@nixpkgs.nixlore.dev>
References: <370264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370264/commits/0ce76d75325dacc66080e6904c01557032ef4ea1
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/ex_doc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/ex_doc/default.nix b/pkgs/development/beam-modules/ex_doc/default.nix
index b46d7fee6ef4..fbc1f8a0da92 100644
--- a/pkgs/development/beam-modules/ex_doc/default.nix
+++ b/pkgs/development/beam-modules/ex_doc/default.nix
@@ -1,4 +1,4 @@
-{ lib, elixir, fetchFromGitHub, fetchMixDeps, mixRelease, nix-update-script }:
+{ lib, elixir, fetchFromGitHub, fetchMixDeps, mixRelease }:
 # Based on ../elixir-ls/default.nix
 
 let
@@ -51,5 +51,4 @@ mixRelease {
     mainProgram = "ex_doc";
     maintainers = with maintainers; [chiroptical];
   };
-  passthru.updateScript = nix-update-script { };
 }
