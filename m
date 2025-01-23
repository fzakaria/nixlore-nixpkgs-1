From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] dotnet/update.nix: fix error when package is up-to-date
Date: Thu, 23 Jan 2025 11:40:23 +0000
Message-ID: <376083.patch.9d19ff2b0739@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/9d19ff2b073910f0ecdf48b2d528273004dbd5be
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: dd9608a5d82e72d260fed32e5da079e833d03c10
---
 pkgs/development/compilers/dotnet/update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index 38b08b85879e..8da082271703 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -98,7 +98,7 @@ writeScript "update-dotnet-vmr.sh" ''
       curl -fsSL "$releaseUrl" -o release.json
 
       if [[ -z $tag && "$tagName" == "${tag}" ]]; then
-          >&2 echo "release is already $release"
+          >&2 echo "release is already $tagName"
           exit
       fi
 
