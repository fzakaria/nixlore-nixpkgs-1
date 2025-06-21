From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/profiles/minimal: don't generate fish completions
Date: Sat, 21 Jun 2025 03:51:30 +0000
Message-ID: <418614.patch.b41bf4567ab7@nixpkgs.nixlore.dev>
In-Reply-To: <418614@nixpkgs.nixlore.dev>
References: <418614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418614/commits/b41bf4567ab73ec73c99d0bc297a3b219b95f6a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dbf39b7ddb142eed801ec0aabcd155d28a3fd458)
---
 nixos/modules/profiles/minimal.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index f4b0ea0668a6..ddeca9601e66 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -27,6 +27,7 @@ in
     # The lessopen package pulls in Perl.
     less.lessopen = mkDefault null;
     command-not-found.enable = mkDefault false;
+    fish.generateCompletions = mkDefault false;
   };
 
   # This pulls in nixos-containers which depends on Perl.
