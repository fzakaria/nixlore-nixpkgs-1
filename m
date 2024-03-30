From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xivlauncher-rb: Inherit `owner`, `rev`, and `hash` from `source`
Date: Sat, 30 Mar 2024 20:05:05 +0000
Message-ID: <300317.patch.fcddb7ec93ad@nixpkgs.nixlore.dev>
In-Reply-To: <300317@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317/commits/fcddb7ec93addc38d51ddf4684716ad4f216a17e
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ash <ash@sorrel.sh>
---
 pkgs/by-name/xi/xivlauncher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index 36b6f9ace15b..c695f60aa028 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -25,10 +25,10 @@ in
     version = source.version;
 
     src = fetchFromGitHub {
-      owner = source.owner;
+      inherit (source) owner;
       repo = "XIVLauncher.Core";
-      rev = source.rev;
-      hash = source.hash;
+      inherit (source) rev;
+      inherit (source) hash;
       fetchSubmodules = true;
     };
 
