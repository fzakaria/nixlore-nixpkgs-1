From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dotnet/update.nix: remove stray debug print
Date: Fri, 06 Dec 2024 16:49:31 +0000
Message-ID: <362489.patch.518a5f83554f@nixpkgs.nixlore.dev>
In-Reply-To: <362489@nixpkgs.nixlore.dev>
References: <362489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362489/commits/518a5f83554f3fd4938ca6a2511e1e244187a8fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d238584a09dc791a2b44f7a58ddbc8fd05752706)
---
 pkgs/development/compilers/dotnet/update.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index 4fa837a4a274..5a44b1d9133f 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -93,9 +93,6 @@ writeScript "update-dotnet-vmr.sh" ''
       tmp="$(mktemp -d)"
       trap 'rm -rf "$tmp"' EXIT
 
-      echo ${lib.escapeShellArg (toString ./update.sh)} \
-          -o ${lib.escapeShellArg (toString bootstrapSdkFile)} --sdk foo
-
       cd "$tmp"
 
       curl -fsSL "$releaseUrl" -o release.json
