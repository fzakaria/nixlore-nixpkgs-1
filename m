From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] dotnet: disable restore in test project creation
Date: Mon, 23 Sep 2024 00:41:45 +0000
Message-ID: <343837.patch.3fb0ab6f5936@nixpkgs.nixlore.dev>
In-Reply-To: <343837@nixpkgs.nixlore.dev>
References: <343837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343837/commits/3fb0ab6f5936466896b49c0cca094ff4cc5a6974
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/common.nix b/pkgs/development/compilers/dotnet/common.nix
index 4858e99eaa71..426eb848d869 100644
--- a/pkgs/development/compilers/dotnet/common.nix
+++ b/pkgs/development/compilers/dotnet/common.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (
                 unpackPhase = ''
                   mkdir test
                   cd test
-                  dotnet new ${template} -o .
+                  dotnet new ${template} -o . --no-restore
                 '';
                 buildPhase = build;
                 dontPatchELF = true;
