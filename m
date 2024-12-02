From: "Marlin Cremers" <marlinc@marlinc.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.rider: use dotnet sdk 8 as sdk 7 has been marked insecure
Date: Mon, 02 Dec 2024 15:57:15 +0000
Message-ID: <361131.patch.350180d0850c@nixpkgs.nixlore.dev>
In-Reply-To: <361131@nixpkgs.nixlore.dev>
References: <361131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361131/commits/350180d0850cd392ca94de1c2cce9852015a6626
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relates to https://github.com/NixOS/nixpkgs/pull/358533

(cherry picked from commit cad8b485ed3bb11cc8f217969908b45c74168a68)
---
 pkgs/applications/editors/jetbrains/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 3c75102d9298..e2552a631bec 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -14,7 +14,6 @@ in
 , zlib
 , python3
 , lldb
-, dotnet-sdk_7
 , dotnet-sdk_8
 , maven
 , openssl
@@ -241,7 +240,7 @@ rec {
 
           for dir in lib/ReSharperHost/linux-*; do
             rm -rf $dir/dotnet
-            ln -s ${dotnet-sdk_7.unwrapped}/share/dotnet $dir/dotnet
+            ln -s ${dotnet-sdk_8.unwrapped}/share/dotnet $dir/dotnet
           done
         )
       '';
