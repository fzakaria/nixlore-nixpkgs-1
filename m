From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-defer: add passthru.updateScript
Date: Tue, 06 May 2025 04:42:13 +0000
Message-ID: <404554.patch.6f93425265b0@nixpkgs.nixlore.dev>
In-Reply-To: <404554@nixpkgs.nixlore.dev>
References: <404554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404554/commits/6f93425265b0e0725f7f96b685467a502740587b
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-defer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zs/zsh-defer/package.nix b/pkgs/by-name/zs/zsh-defer/package.nix
index b256e19d539d..99431a369ca7 100644
--- a/pkgs/by-name/zs/zsh-defer/package.nix
+++ b/pkgs/by-name/zs/zsh-defer/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,8 @@ stdenv.mkDerivation rec {
     cp zsh-defer* $out/share/zsh-defer
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     description = "Deferred execution of zsh commands";
     homepage = "https://github.com/romkatv/zsh-defer";
