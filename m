From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scarab: Build on more platforms
Date: Sat, 28 Sep 2024 08:14:37 +0000
Message-ID: <345047.patch.414cff45b8c4@nixpkgs.nixlore.dev>
In-Reply-To: <345047@nixpkgs.nixlore.dev>
References: <345047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345047/commits/414cff45b8c4e09b8e657ef1fc32d8f98299e7ea
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream builds on all major platforms
<https://github.com/fifty-six/Scarab/blob/c29d959e1a5f8165395e691aa0ce6504168a597b/.github/workflows/dotnet.yml>.
---
 pkgs/tools/games/scarab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/games/scarab/default.nix b/pkgs/tools/games/scarab/default.nix
index 25ac92691e89..b8f6a9d5786b 100644
--- a/pkgs/tools/games/scarab/default.nix
+++ b/pkgs/tools/games/scarab/default.nix
@@ -78,6 +78,6 @@ buildDotnetModule rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ huantian ];
     mainProgram = "Scarab";
-    platforms = platforms.linux;
+    platforms = platforms.unix ++ platforms.windows;
   };
 }
