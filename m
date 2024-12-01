From: "Emil Lindqvist" <emil@lindqvist.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.rider: Use unwrapped location of sdk
Date: Sun, 01 Dec 2024 15:02:39 +0000
Message-ID: <360788.patch.bf63d8b0fa19@nixpkgs.nixlore.dev>
In-Reply-To: <360788@nixpkgs.nixlore.dev>
References: <360788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360788/commits/bf63d8b0fa19a7807694636a4cd3d9049c4de18a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rider needs the location of the actual sdk to function. This commit uses the unwrapped sdk location instead of the wrapper which causes errors on startup of Rider. The issue makes it impossible to use Rider in practice.

(cherry picked from commit f3ea13c87991252d2b3dc19d86fca5a4f7e2a4ab)
---
 pkgs/applications/editors/jetbrains/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 706fdde5aa5a..97575fbe9442 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -240,7 +240,7 @@ rec {
 
           for dir in lib/ReSharperHost/linux-*; do
             rm -rf $dir/dotnet
-            ln -s ${dotnet-sdk_7} $dir/dotnet
+            ln -s ${dotnet-sdk_7.unwrapped}/share/dotnet $dir/dotnet
           done
         )
       '';
