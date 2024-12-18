From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] ilspycmd: simplify hostPlatform checks
Date: Wed, 18 Dec 2024 04:49:43 +0000
Message-ID: <366067.patch.7bf295f2f844@nixpkgs.nixlore.dev>
In-Reply-To: <366067@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067/commits/7bf295f2f8446944d8cb92f7ac41d343113e1523
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/formula/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/formula/package.nix b/pkgs/by-name/fo/formula/package.nix
index 951ae976f468..7913d9ec8a7e 100644
--- a/pkgs/by-name/fo/formula/package.nix
+++ b/pkgs/by-name/fo/formula/package.nix
@@ -25,10 +25,10 @@ buildDotnetModule (finalAttrs: {
   projectFile = "Src/CommandLine/CommandLine.csproj";
 
   postFixup =
-    lib.optionalString stdenvNoCC.isLinux ''
+    lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       mv $out/bin/CommandLine $out/bin/formula
     ''
-    + lib.optionalString stdenvNoCC.isDarwin ''
+    + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
       makeWrapper ${dotnetCorePackages.runtime_8_0}/bin/dotnet $out/bin/formula \
         --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
         --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
