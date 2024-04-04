From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] patch-nupkgs: use --add-rpath instead of --set-rpath
Date: Thu, 04 Apr 2024 13:29:06 +0000
Message-ID: <301546.patch.b2c788ad1b4d@nixpkgs.nixlore.dev>
In-Reply-To: <301546@nixpkgs.nixlore.dev>
References: <301546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301546/commits/b2c788ad1b4d483640c381438cb17f0f0e3fb059
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids stripping $ORIGIN from libs that need it.
---
 pkgs/development/compilers/dotnet/patch-nupkgs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
index 0f1173056f04..b935e4893e69 100644
--- a/pkgs/development/compilers/dotnet/patch-nupkgs.nix
+++ b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
@@ -51,7 +51,7 @@ in writeShellScriptBin "patch-nupkgs" ''
           --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
           "$tmp" ||:
         patchelf \
-          --set-rpath "${binaryRPath}" \
+          --add-rpath "${binaryRPath}" \
           "$tmp" ||:
         mv "$tmp" "$p"
       fi
