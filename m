From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] dotnetCorePackages.fetchNupkg: run missing hooks
Date: Fri, 06 Sep 2024 02:13:02 +0000
Message-ID: <339953.patch.32ccfdc27854@nixpkgs.nixlore.dev>
In-Reply-To: <339953@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953/commits/32ccfdc278542a03cce351b9346e3bfa87802ae0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/fetch-nupkg/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/default.nix b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
index 66bf503a6518..031a8d50207a 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/default.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/default.nix
@@ -38,9 +38,13 @@ stdenvNoCC.mkDerivation rec {
   ];
 
   unpackPhase = ''
+    runHook preUnpack
+
     unzip -nqd source $src
     chmod -R +rw source
     cd source
+
+    runHook postUnpack
   '';
 
   prePatch = ''
@@ -53,10 +57,14 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     dir=$out/share/nuget/packages/${lib.toLower pname}/${lib.toLower version}
     mkdir -p $dir
     cp -r . $dir
     echo {} > "$dir"/.nupkg.metadata
+
+    runHook postInstall
   '';
 
   preFixup = ''
