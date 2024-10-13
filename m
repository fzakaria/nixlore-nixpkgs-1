From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: update resharper dotnet sdk
Date: Sun, 13 Oct 2024 20:08:46 +0000
Message-ID: <348339.patch.47b328c2ccc2@nixpkgs.nixlore.dev>
In-Reply-To: <348339@nixpkgs.nixlore.dev>
References: <348339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348339/commits/47b328c2ccc2f805869026306fa6209f9946bd8f
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IDEs using this (Rider/CLion) are designed in a way to run even with .NET Framework to make code sharing with ReSharper for VS easier, which is why not updating the runtime "works" but we are losing on performance improvements and this can break plugins which assume the newer runtime version.
---
 pkgs/applications/editors/jetbrains/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 0e3241a0397c..10466aac7553 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -14,7 +14,7 @@ in
 , zlib
 , python3
 , lldb
-, dotnet-sdk_7
+, dotnet-sdk_8
 , maven
 , openssl
 , expat
@@ -126,7 +126,7 @@ rec {
 
         for dir in plugins/clion-radler/DotFiles/linux-*; do
           rm -rf $dir/dotnet
-          ln -s ${dotnet-sdk_7} $dir/dotnet
+          ln -s ${dotnet-sdk_8} $dir/dotnet
         done
       )
     '';
@@ -230,7 +230,7 @@ rec {
 
           for dir in lib/ReSharperHost/linux-*; do
             rm -rf $dir/dotnet
-            ln -s ${dotnet-sdk_7} $dir/dotnet
+            ln -s ${dotnet-sdk_8} $dir/dotnet
           done
         )
       '';
