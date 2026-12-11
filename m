From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.memprof-limits: 0.2.1 -> 0.3.0
Date: Fri, 11 Dec 2026 22:11:13 +0000
Message-ID: <601052.patch.20a64e8c8e8f@nixpkgs.nixlore.dev>
In-Reply-To: <601052@nixpkgs.nixlore.dev>
References: <601052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601052/commits/20a64e8c8e8f14908c5568c0f3bd44fc02de9118
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d17d12fc37f1bf7c7c20bbc30f209b2923a6ac5)
---
 pkgs/development/ocaml-modules/memprof-limits/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 7f1d9694ffe2..93238d5ed187 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -3,17 +3,18 @@
   buildDunePackage,
   fetchFromGitLab,
   ocaml,
+  cppo,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "memprof-limits";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitLab {
     owner = "gadmm";
     repo = "memprof-limits";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
+    hash = "sha256-k/uB1jDQtE/PkVPU8zg8cpOmlPttTWVpKerQ0HuWfuI=";
   };
   nativeBuildInputs = [ cppo ];
 
@@ -24,6 +25,5 @@ buildDunePackage (finalAttrs: {
     description = "Memory limits, allocation limits, and thread cancellation for OCaml";
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ alizter ];
-    broken = !(lib.versionOlder ocaml.version "5.0.0");
   };
 })
