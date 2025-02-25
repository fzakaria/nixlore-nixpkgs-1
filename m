From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] matrix-synapse.tools: fix the eval (delete)
Date: Tue, 25 Feb 2025 17:42:50 +0000
Message-ID: <385068.patch.7d1ed12e3745@nixpkgs.nixlore.dev>
In-Reply-To: <385068@nixpkgs.nixlore.dev>
References: <385068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385068/commits/7d1ed12e3745c5207ee0f85e797682e2d35e5379
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. matrix-synapse.tools
    error: attribute 'tools' missing
       at pkgs/by-name/ma/matrix-synapse/package.nix:47:54:
           46|     # for backward compatibility
           47|     inherit (matrix-synapse-unwrapped) plugins tests tools;
             |                                                      ^
           48|   };
---
 pkgs/by-name/ma/matrix-synapse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-synapse/package.nix b/pkgs/by-name/ma/matrix-synapse/package.nix
index 084816b1f383..9a7357a25735 100644
--- a/pkgs/by-name/ma/matrix-synapse/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     unwrapped = matrix-synapse-unwrapped;
 
     # for backward compatibility
-    inherit (matrix-synapse-unwrapped) plugins tests tools;
+    inherit (matrix-synapse-unwrapped) plugins tests;
   };
 
   # Carry the maintainer, licenses, and various useful information.
