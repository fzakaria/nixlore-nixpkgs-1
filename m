From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gamemode: add gamemode group
Date: Thu, 18 Jan 2024 23:53:27 +0000
Message-ID: <281909.patch.b250e162d668@nixpkgs.nixlore.dev>
In-Reply-To: <281909@nixpkgs.nixlore.dev>
References: <281909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281909/commits/b250e162d6683deffab11c965ac04f5eb9943c66
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gamemode 1.8 requires users to be in the gamemode group to set the CPU
governor, so we should automatically create it when it's enabled.
---
 nixos/modules/programs/gamemode.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index 344f392852e2..2bb92ed8e0ef 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -90,6 +90,8 @@ in
         ];
       };
     };
+
+    users.groups.gamemode = { };
   };
 
   meta = {
