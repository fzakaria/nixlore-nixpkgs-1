From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] octavePackages.optim: mark as broken
Date: Sun, 30 Mar 2025 01:13:49 +0000
Message-ID: <394495.patch.1dc27975d1c1@nixpkgs.nixlore.dev>
In-Reply-To: <394495@nixpkgs.nixlore.dev>
References: <394495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394495/commits/1dc27975d1c106ccefcce2b9d7f3f75f16c3970f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/optim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/octave-modules/optim/default.nix b/pkgs/development/octave-modules/optim/default.nix
index 2ec31512ac8f..e0aaef524a9f 100644
--- a/pkgs/development/octave-modules/optim/default.nix
+++ b/pkgs/development/octave-modules/optim/default.nix
@@ -36,5 +36,7 @@ buildOctavePackage rec {
     # Modified BSD code seems removed
     maintainers = with lib.maintainers; [ KarlJoad ];
     description = "Non-linear optimization toolkit";
+    # Hasn't been updated since 2022, and fails to build with octave >= 10.1.0
+    broken = true;
   };
 }
