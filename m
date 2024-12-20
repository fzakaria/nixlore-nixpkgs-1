From: "Teo Camarasu" <teofilcamarasu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix infinite recursion
Date: Fri, 20 Dec 2024 13:19:07 +0000
Message-ID: <366815.patch.cc02d83d42e6@nixpkgs.nixlore.dev>
In-Reply-To: <366815@nixpkgs.nixlore.dev>
References: <366815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366815/commits/cc02d83d42e6a9790f00aa0edd2acc4d836793df
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/hadrian/make-hadrian.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
index dc8a8510a310..be6c1893d0a8 100644
--- a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
@@ -42,6 +42,10 @@ let
           directory = final.directory_1_3_9_0;
           # Depends on directory
           process = final.process_1_6_25_0;
+          # Disable checks to avoid infinite recursion
+          file-io = prev.file-io.override (
+            args: args // { mkDerivation = drv: args.mkDerivation (drv // { doCheck = false; }); }
+          );
         }
       )
     else
