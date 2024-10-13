From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/system/architectures: Correct Alder Lake inferiors
Date: Sun, 13 Oct 2024 11:04:25 +0000
Message-ID: <348237.patch.9d84fb0584ba@nixpkgs.nixlore.dev>
In-Reply-To: <348237@nixpkgs.nixlore.dev>
References: <348237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348237/commits/9d84fb0584ba2e1edf1a414335eecd7e4e73b4e6
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index 87cec7ec89e0..119b99df1bed 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -386,8 +386,7 @@ rec {
       sapphirerapids = [ "tigerlake" ] ++ inferiors.tigerlake;
       emeraldrapids = [ "sapphirerapids" ] ++ inferiors.sapphirerapids;
 
-      # CX16 does not exist on alderlake, while it does on nearly all other intel CPUs
-      alderlake = [ ];
+      alderlake = [ "skylake" ] ++ inferiors.skylake;
       sierraforest = [ "alderlake" ] ++ inferiors.alderlake;
 
       # x86_64 AMD
