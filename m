From: "Mathew Polzin" <mpolzin@workwithopal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] protoc-gen-elixir: use mixRelease escriptBinName
Date: Mon, 05 May 2025 16:27:40 +0000
Message-ID: <404412.patch.c7ab7b947ce7@nixpkgs.nixlore.dev>
In-Reply-To: <404412@nixpkgs.nixlore.dev>
References: <404412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404412/commits/c7ab7b947ce7f5e08b67b2aa28cec5ad87a72b35
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-elixir/package.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-elixir/package.nix b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
index b51076f75f0f..96af826fd59f 100644
--- a/pkgs/by-name/pr/protoc-gen-elixir/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
@@ -25,20 +25,7 @@ mixRelease rec {
     hash = "sha256-T1uL3xXXmCkobJJhS3p6xMrJUyiim3AMwaG87/Ix7A8=";
   };
 
-  buildInputs = [ erlang ];
-
-  postBuild = ''
-    mix do escript.build
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp protoc-gen-elixir $out/bin
-
-    runHook postInstall
-  '';
+  escriptBinName = "protoc-gen-elixir";
 
   passthru.updateScript = nix-update-script { };
 
