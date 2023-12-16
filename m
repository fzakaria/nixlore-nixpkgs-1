From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/tests/common/resolver: Aliases should be accumulated in a flat list
Date: Sat, 16 Dec 2023 11:33:24 +0000
Message-ID: <274704.patch.adb29d3954d1@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/adb29d3954d149f24052054f9f2ea43ed63474be
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, they were accumulated in a nested list, which is arguably a bug
and a typo between `optional` and `optionals`.
---
 nixos/tests/common/resolver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/common/resolver.nix b/nixos/tests/common/resolver.nix
index af1c0352d4cc..2304ce1e9e04 100644
--- a/nixos/tests/common/resolver.nix
+++ b/nixos/tests/common/resolver.nix
@@ -63,7 +63,7 @@
             matched = builtins.match "[ \t]+(${reHost})(.*)" str;
             continue = lib.singleton (lib.head matched)
                     ++ matchAliases (lib.last matched);
-          in lib.optional (matched != null) continue;
+          in lib.optionals (matched != null) continue;
 
           matchLine = str: let
             result = builtins.match "[ \t]*(${reIp})[ \t]+(${reHost})(.*)" str;
