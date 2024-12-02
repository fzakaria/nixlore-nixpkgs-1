From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: use nix 2.24
Date: Mon, 02 Dec 2024 17:59:07 +0000
Message-ID: <361166.patch.5033c3b943ed@nixpkgs.nixlore.dev>
In-Reply-To: <361166@nixpkgs.nixlore.dev>
References: <361166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361166/commits/5033c3b943edeb83e6a043109e4d5f5ffb0501f2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d65d18f1e48709dfdc7ca70b8945a1818aa870b5)
---
 ci/eval/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 5bd2b48d710d..1855efc79f5e 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -5,7 +5,7 @@
   linkFarm,
   time,
   procps,
-  nix,
+  nixVersions,
   jq,
   sta,
 }:
@@ -29,6 +29,8 @@ let
       );
     };
 
+  nix = nixVersions.nix_2_24;
+
   supportedSystems = import ../supportedSystems.nix;
 
   attrpathsSuperset =
