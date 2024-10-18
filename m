From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wine: Add `tools` output
Date: Fri, 18 Oct 2024 12:21:16 +0000
Message-ID: <349524.patch.acc726fdacdd@nixpkgs.nixlore.dev>
In-Reply-To: <349524@nixpkgs.nixlore.dev>
References: <349524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349524/commits/acc726fdacddff7f8b1daf3379b741a4c680e716
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index cff069a2e75c..f68f00306605 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -57,6 +57,8 @@ lib.optionalAttrs (buildScript != null) { builder = buildScript; }
 
   pname = prevName + lib.optionalString (wineRelease != "stable" && wineRelease != "unstable") "-${wineRelease}";
 
+  outputs = [ "out" "tools" ];
+
   # Fixes "Compiler cannot create executables" building wineWow with mingwSupport
   strictDeps = true;
 
@@ -142,7 +144,10 @@ lib.optionalAttrs (buildScript != null) { builder = buildScript; }
 
   postInstall = let
     links = prefix: pkg: "ln -s ${pkg} $out/${prefix}/${pkg.name}";
-  in lib.optionalString supportFlags.embedInstallers ''
+  in ''
+    mkdir -p "$tools"
+    cp -avT tools "$tools/tools" # not a typo; grep `/configure` for `$wine_cv_toolsdir`
+  '' + lib.optionalString supportFlags.embedInstallers ''
     mkdir -p $out/share/wine/gecko $out/share/wine/mono/
     ${lib.strings.concatStringsSep "\n"
           ((map (links "share/wine/gecko") geckos)
