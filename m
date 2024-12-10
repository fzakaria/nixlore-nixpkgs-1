From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zsh-you-should-use: add update script
Date: Tue, 10 Dec 2024 08:36:14 +0000
Message-ID: <363849.patch.da186a6585ca@nixpkgs.nixlore.dev>
In-Reply-To: <363849@nixpkgs.nixlore.dev>
References: <363849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363849/commits/da186a6585ca1d24abf1bf94daf8deb15686fb11
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-you-should-use/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-you-should-use/package.nix b/pkgs/by-name/zs/zsh-you-should-use/package.nix
index e39bd39e5275..00694cd5713b 100644
--- a/pkgs/by-name/zs/zsh-you-should-use/package.nix
+++ b/pkgs/by-name/zs/zsh-you-should-use/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub, gitUpdater }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-you-should-use";
@@ -18,6 +18,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -D you-should-use.plugin.zsh $out/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     homepage = "https://github.com/MichaelAquilina/zsh-you-should-use";
     license = lib.licenses.gpl3;
