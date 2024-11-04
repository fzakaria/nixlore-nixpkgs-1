From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vector: readd missing mig command on darwin
Date: Mon, 04 Nov 2024 20:02:35 +0000
Message-ID: <353701.patch.12437967ee8c@nixpkgs.nixlore.dev>
In-Reply-To: <353701@nixpkgs.nixlore.dev>
References: <353701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353701/commits/12437967ee8ca9a96576eb9e33462381e8913266
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/277167788
---
 pkgs/tools/misc/vector/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 19b25edf65d2..8ba2543ac1bd 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -22,6 +22,7 @@
   git,
   nixosTests,
   nix-update-script,
+  darwin,
 }:
 
 let
@@ -57,7 +58,9 @@ rustPlatform.buildRustPackage {
     perl
     git
     rustPlatform.bindgenHook
-  ];
+  ]
+    # Provides the mig command used by the build scripts
+    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.bootstrap_cmds;
   buildInputs =
     [
       oniguruma
