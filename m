From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nohydra: build for buldPlatform only for now
Date: Thu, 30 Nov 2023 04:14:06 +0000
Message-ID: <271101.patch.95880919b294@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/95880919b294262e0d82958a1f3901ebc2d04713
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/nohydra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/nohydra/default.nix b/pkgs/top-level/nohydra/default.nix
index d86f48f5be01..9bd92a432340 100644
--- a/pkgs/top-level/nohydra/default.nix
+++ b/pkgs/top-level/nohydra/default.nix
@@ -121,6 +121,7 @@ let
     #   TODO: open an issue in github.com/nixos/nix and link it here
     # also, ${moreutils}/bin/parallel ensures interleaving at \n but json has multiline output.
     "--arg" "checkMeta" (lib.boolToString enableCheckMeta)
+    "--arg" "systems" "null"
     "--arg" "includeBroken" (lib.boolToString includeBroken)
     "-f" "pkgs/top-level/release-outpaths${lib.optionalString enableParallel "-parallel"}.nix"
   ] ++ lib.optionals enableParallel [
