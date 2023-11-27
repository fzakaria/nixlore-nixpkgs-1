From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-doc: broken
Date: Mon, 27 Nov 2023 20:35:10 +0000
Message-ID: <270484.patch.50a553c63540@nixpkgs.nixlore.dev>
In-Reply-To: <270484@nixpkgs.nixlore.dev>
References: <270484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270484/commits/50a553c635402e2578a89dec09a596bdd5978f81
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-doc` contains a unit test that breaks on current Nixpkgs builds.
As I'm not sure what the test is supposed to check for exactly
and whether the breakage might have been caused by a recent update
of `nix` (the project depends on `nix-expr`), I propose simply marking
it as such for now.

I also opened a corresponding GitHub issue upstream:
https://github.com/lf-/nix-doc/issues/24
---
 pkgs/tools/package-management/nix-doc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
index b5cc15704c32..427e354a77b8 100644
--- a/pkgs/tools/package-management/nix-doc/default.nix
+++ b/pkgs/tools/package-management/nix-doc/default.nix
@@ -39,5 +39,9 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ maintainers.lf- ];
     platforms = platforms.unix;
     mainProgram = "nix-doc";
+
+    # `nix-doc` currently contains a broken unit test, which causes the check phase to fail.
+    # https://github.com/lf-/nix-doc/issues/24
+    broken = true;
   };
 }
