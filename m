From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: fix opencl support
Date: Mon, 04 Nov 2024 18:04:31 +0000
Message-ID: <353678.patch.66e4f1e06ec7@nixpkgs.nixlore.dev>
In-Reply-To: <353678@nixpkgs.nixlore.dev>
References: <353678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353678/commits/66e4f1e06ec7e0025f62f19f897d16d8509e7c68
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves the following error:
> Can't read source kernel: No such file or directory
---
 pkgs/tools/security/john/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
index 5f27e61ec39f..a1f9b5c1721c 100644
--- a/pkgs/tools/security/john/default.nix
+++ b/pkgs/tools/security/john/default.nix
@@ -121,6 +121,8 @@ stdenv.mkDerivation rec {
     cp -vt "$out/share/john/rules" ../run/rules/*.rule
     cp -vrt "$out/share/doc/john" ../doc/*
     cp -vt "$out/${perlPackages.perl.libPrefix}" ../run/lib/*
+  '' + lib.optionalString withOpenCL ''
+    cp -vrt "$out/share/john" ../run/opencl
   '';
 
   postFixup = ''
