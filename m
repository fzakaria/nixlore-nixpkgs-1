From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] dotnet: fix updateScript
Date: Sat, 12 Oct 2024 11:11:31 +0000
Message-ID: <348077.patch.df3bbbebcd32@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077/commits/df3bbbebcd329775ff6254fa5012b1361cedce80
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/build-dotnet.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index b43d30eb6c82..3d48e1d98178 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -194,10 +194,10 @@ mkCommon type rec {
         let
           majorVersion = lib.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
         in
-        writeShellScript "update-dotnet-${majorVersion}" ''
-          pushd pkgs/development/compilers/dotnet
-          exec ${./update.sh} "${majorVersion}"
-        '';
+        [
+          ./update.sh
+          majorVersion
+        ];
     };
 
   meta = with lib; {
