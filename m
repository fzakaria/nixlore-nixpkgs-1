From: "Smaug123" <3138005+Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: fix fetchDeps null handling
Date: Tue, 16 Jul 2024 07:36:13 +0000
Message-ID: <327590.patch.7924a2513e65@nixpkgs.nixlore.dev>
In-Reply-To: <327590@nixpkgs.nixlore.dev>
References: <327590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327590/commits/7924a2513e651c4007a35b4a8cd896339d0f8d77
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 9dd36b03fc48..4bb9432b1cb3 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -227,8 +227,8 @@ stdenvNoCC.mkDerivation (args // {
         else
           ''$(mktemp -t "${pname}-deps-XXXXXX.nix")'';
       storeSrc = srcOnly args;
-      projectFileStr = lib.escapeShellArg projectFiles;
-      testProjectFileStr = lib.escapeShellArg testProjectFiles;
+      projectFileStr = lib.escapeShellArgs projectFiles;
+      testProjectFileStr = lib.escapeShellArgs testProjectFiles;
       path = lib.makeBinPath [
         coreutils
         runtimeShellPackage
