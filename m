From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: Restrict canExecute on Darwin to the same darwinPlatform
Date: Thu, 05 Jun 2025 15:55:52 +0000
Message-ID: <414268.patch.3e88c6ae872c@nixpkgs.nixlore.dev>
In-Reply-To: <414268@nixpkgs.nixlore.dev>
References: <414268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414268/commits/3e88c6ae872c7b36486f9e243482096d3efc729c
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not able to _just_ execute binaries built for another platform
on Darwin.
---
 lib/systems/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index cd1448d811fa..0aa44ae04298 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -109,7 +109,8 @@ let
               )
               # if platform has gcc.arch defined but final doesn't, don't assume it can be executed
               || (platform ? gcc.arch -> !(final ? gcc.arch))
-          );
+          )
+          && (final.isDarwin -> (final.darwinPlatform == platform.darwinPlatform));
 
         isCompatible =
           _:
