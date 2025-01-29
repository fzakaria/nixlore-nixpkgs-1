From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/types: init custom deprecation
Date: Wed, 29 Jan 2025 10:14:37 +0000
Message-ID: <377718.patch.0a0d251dcfdc@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718/commits/0a0d251dcfdcfe20dce67dcbf22dd59c08e156ea
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builtins.warn does abort the evaluation when NIX_ABORT_ON_WARN is set
this leads to failing in documentation rendering where nixosOptionsDoc is called with warningsAreErrors=true (default)
bigger renames are therefore impossible with lib.warn / builtins.warn

The introduction allows for soft deprecation of types without breaking NixOS or downstream documentation tooling
---
 lib/types.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index e74775d0a27a..9a7c47e6dc8c 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -90,6 +90,9 @@ let
     '' payload.elemType;
   };
 
+  # Custom that doesn't abort if NIX_ABORT_ON_WARN is set.
+  # This is needed for deprecations that are to big to change at once
+  deprecated = msg: v: builtins.trace "[1;35mDeprecation warning:[0m ${msg}" v;
 
   outer_types =
 rec {
