From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: expose stage0 vmr derivations
Date: Sat, 13 Jul 2024 12:50:40 +0000
Message-ID: <326815.patch.36590a42fec5@nixpkgs.nixlore.dev>
In-Reply-To: <326815@nixpkgs.nixlore.dev>
References: <326815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326815/commits/36590a42fec5d406b470878e019eb5e9a54cc91d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only meant to be a helper for testing, so recursion is disabled.
---
 pkgs/development/compilers/dotnet/stage1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/stage1.nix b/pkgs/development/compilers/dotnet/stage1.nix
index 4212aaaab024..319c83bd1fa7 100644
--- a/pkgs/development/compilers/dotnet/stage1.nix
+++ b/pkgs/development/compilers/dotnet/stage1.nix
@@ -24,4 +24,4 @@ let
     };
   });
 
-in mkPackages { inherit vmr; }
+in mkPackages { inherit vmr; } // { stage0 = lib.dontRecurseIntoAttrs stage0; }
