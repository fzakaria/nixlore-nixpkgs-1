From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youki: fix cross compilation
Date: Sun, 29 Sep 2024 13:37:48 +0000
Message-ID: <345297.patch.6ca3efada5b1@nixpkgs.nixlore.dev>
In-Reply-To: <345297@nixpkgs.nixlore.dev>
References: <345297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345297/commits/6ca3efada5b1e67cbaa2f99170c258b4d587cf05
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youki/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/yo/youki/package.nix b/pkgs/by-name/yo/youki/package.nix
index f7287eedc961..b8b66f96f507 100644
--- a/pkgs/by-name/yo/youki/package.nix
+++ b/pkgs/by-name/yo/youki/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   installShellFiles,
+  getconf,
   dbus,
   libseccomp,
   systemd,
@@ -24,6 +25,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     pkg-config
     installShellFiles
+    getconf
   ];
 
   buildInputs = [
