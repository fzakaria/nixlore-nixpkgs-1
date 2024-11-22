From: "Emil Lindqvist" <emil@lindqvist.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.rider: Use unwrapped location of sdk
Date: Fri, 22 Nov 2024 16:14:45 +0000
Message-ID: <358178.patch.f3ea13c87991@nixpkgs.nixlore.dev>
In-Reply-To: <358178@nixpkgs.nixlore.dev>
References: <358178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358178/commits/f3ea13c87991252d2b3dc19d86fca5a4f7e2a4ab
X-GitHub-Login: archevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rider needs the location of the actual sdk to function. This commit uses the unwrapped sdk location instead of the wrapper which causes errors on startup of Rider. The issue makes it impossible to use Rider in practice.
---
 pkgs/applications/editors/jetbrains/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 0e3241a0397c..5e837de7b343 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -230,7 +230,7 @@ rec {
 
           for dir in lib/ReSharperHost/linux-*; do
             rm -rf $dir/dotnet
-            ln -s ${dotnet-sdk_7} $dir/dotnet
+            ln -s ${dotnet-sdk_7.unwrapped}/share/dotnet $dir/dotnet
           done
         )
       '';
