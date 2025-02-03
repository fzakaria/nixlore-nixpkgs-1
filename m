From: "nick" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update picom.nix
Date: Mon, 03 Feb 2025 18:19:50 +0000
Message-ID: <379151.patch.82e5c67b12c6@nixpkgs.nixlore.dev>
In-Reply-To: <379151@nixpkgs.nixlore.dev>
References: <379151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379151/commits/82e5c67b12c61a677ca9c45339a72482c23e662b
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding comments again because I didn't realize I removed them
---
 nixos/modules/services/x11/picom.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 6231178014cb..02c7a219234c 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -20,6 +20,9 @@ let
 
   mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
 
+  # Basically a tinkered lib.generators.mkKeyValueDefault
+  # It either serializes a top-level definition "key: { values };"
+  # or an expression "key = { values };"
   mkAttrsString = 
     top: toList:
       mapAttrsToList (
