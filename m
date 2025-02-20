From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/nix: add page size feature
Date: Thu, 20 Feb 2025 21:05:13 +0000
Message-ID: <383756.patch.245a1d8e5ac2@nixpkgs.nixlore.dev>
In-Reply-To: <383756@nixpkgs.nixlore.dev>
References: <383756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383756/commits/245a1d8e5ac224a525a38d9efa4192f87fbf0a9f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index b59b0f3cd0f6..c9dfe0df5736 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -56,7 +56,7 @@ let
       ++ map (x: "gccarch-${x}") (
         systems.architectures.inferiors.${pkgs.stdenv.hostPlatform.gcc.arch} or [ ]
       )
-    );
+    ) ++ map (v: "pages-${builtins.toString (v / 1024)}") pkgs.stdenv.hostPlatform.pageSize.range;
 
   legacyConfMappings = {
     useSandbox = "sandbox";
