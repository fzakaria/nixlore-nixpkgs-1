From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] csharp-ls: fix updateScript
Date: Mon, 25 Nov 2024 16:15:06 +0000
Message-ID: <359035.patch.c5b49e35978b@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/c5b49e35978b10c12bc2b6825d823897b0e1d38f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97318b96d6d093ba93b825b03b065fb3d07ad1c4)
---
 pkgs/by-name/cs/csharp-ls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index 75ad3c6aaf13..1ae39b36d2bb 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -17,7 +17,7 @@ buildDotnetGlobalTool rec {
   dotnet-sdk = sdk_8_0;
   dotnet-runtime = sdk_8_0;
 
-  passthru.tests = {
+  passthru = {
     updateScript = nix-update-script { };
   };
 
