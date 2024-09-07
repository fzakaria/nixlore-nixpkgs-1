From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vid-stab: Add passthru.updateScript
Date: Sat, 07 Sep 2024 12:34:38 +0000
Message-ID: <340300.patch.30e48f511e03@nixpkgs.nixlore.dev>
In-Reply-To: <340300@nixpkgs.nixlore.dev>
References: <340300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340300/commits/30e48f511e03fdc284fa813008b92a9140fdd00e
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vid-stab/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vi/vid-stab/package.nix b/pkgs/by-name/vi/vid-stab/package.nix
index 0d05d7cbdbd2..ee00a7b1d4f0 100644
--- a/pkgs/by-name/vi/vid-stab/package.nix
+++ b/pkgs/by-name/vi/vid-stab/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   llvmPackages,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,6 +22,8 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = with lib; {
     description = "Video stabilization library";
     homepage = "http://public.hronopik.de/vid.stab/";
