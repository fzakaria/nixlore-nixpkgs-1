From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixpkgs-hammering: add passthru.updateScript
Date: Sat, 06 Apr 2024 12:12:36 +0000
Message-ID: <302081.patch.9996f28455e6@nixpkgs.nixlore.dev>
In-Reply-To: <302081@nixpkgs.nixlore.dev>
References: <302081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302081/commits/9996f28455e6578904d699fcfeb66e1256696b83
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixpkgs-hammering/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/nix/nixpkgs-hammering/default.nix b/pkgs/tools/nix/nixpkgs-hammering/default.nix
index b5f1e51dd232..82728b6e481a 100644
--- a/pkgs/tools/nix/nixpkgs-hammering/default.nix
+++ b/pkgs/tools/nix/nixpkgs-hammering/default.nix
@@ -5,6 +5,7 @@
 , makeWrapper
 , python3
 , nix
+, unstableGitUpdater
 }:
 
 let
@@ -56,6 +57,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = meta // {
     mainProgram = "nixpkgs-hammer";
   };
