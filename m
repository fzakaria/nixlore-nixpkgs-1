From: "Niko Strijbol" <strijbol.niko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.clion: fix .NET version for Clion 2024.3
Date: Wed, 27 Nov 2024 10:50:17 +0000
Message-ID: <359548.patch.b97c61327417@nixpkgs.nixlore.dev>
In-Reply-To: <359548@nixpkgs.nixlore.dev>
References: <359548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359548/commits/b97c6132741726c1347c24eb134a20a7be847e68
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps it to .NET 8 and uses the unwrapped version.
See #358178

(cherry picked from commit 2d31028ce6e3993fdace9155069909469becced3)
---
 pkgs/applications/editors/jetbrains/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 0e3241a0397c..76cd4ac02869 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -15,6 +15,7 @@ in
 , python3
 , lldb
 , dotnet-sdk_7
+, dotnet-sdk_8
 , maven
 , openssl
 , expat
@@ -126,7 +127,7 @@ rec {
 
         for dir in plugins/clion-radler/DotFiles/linux-*; do
           rm -rf $dir/dotnet
-          ln -s ${dotnet-sdk_7} $dir/dotnet
+          ln -s ${dotnet-sdk_8.unwrapped}/share/dotnet $dir/dotnet
         done
       )
     '';
