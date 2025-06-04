From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/meta: Support non-existent _file in meta.tests
Date: Wed, 04 Jun 2025 12:55:52 +0000
Message-ID: <413892.patch.ecc7c9100aeb@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/ecc7c9100aebc4090358e6dda6e93091a8530f78
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_file can be set to a string that does not represent a file path.
This is a useful and accepted practice, so it should just work.
---
 nixos/modules/misc/meta.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 05b9a4a32d73..6499b05ac4c4 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -42,9 +42,6 @@ let
     merge = loc: defs: defs;
   };
 
-  # TODO: add to lib?
-  resolveDefaultNix = p: if lib.pathType p == "directory" then p + "/default.nix" else p;
-
   /**
     Custom type for `meta.tests` option.
   */
