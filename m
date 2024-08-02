From: "Spencer Pogorzelski" <34356756+Scoder12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ida-free: add openssl dependency to libida64
Date: Fri, 02 Aug 2024 02:19:51 +0000
Message-ID: <331654.patch.072406a37f41@nixpkgs.nixlore.dev>
In-Reply-To: <331654@nixpkgs.nixlore.dev>
References: <331654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331654/commits/072406a37f418489472abd6c39d852f2fe1cd5e3
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cloud decompiler is currently not working because it tries to
dlopen() openssl. openssl is added to the RUNPATH of the main ida64
binary, but not of this helper library. Tell autoPatchelf to add it by
adding a reference to it.
---
 pkgs/by-name/id/ida-free/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index 87d7457280ef..237080eced38 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -121,6 +121,10 @@ stdenv.mkDerivation rec {
       ln -s $IDADIR/$bb $out/bin/$bb
     done
 
+    # runtimeDependencies don't get added to non-executables, and openssl is needed
+    #  for cloud decompilation
+    patchelf --add-needed libcrypto.so $IDADIR/libida64.so
+
     runHook postInstall
   '';
 
