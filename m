From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zsh-you-should-use: hardcode tput dependency
Date: Tue, 10 Dec 2024 08:36:15 +0000
Message-ID: <363849.patch.98738252fb9c@nixpkgs.nixlore.dev>
In-Reply-To: <363849@nixpkgs.nixlore.dev>
References: <363849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363849/commits/98738252fb9cbf19354bab16793c43b56a791cb8
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-you-should-use/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-you-should-use/package.nix b/pkgs/by-name/zs/zsh-you-should-use/package.nix
index 00694cd5713b..03c184edaca3 100644
--- a/pkgs/by-name/zs/zsh-you-should-use/package.nix
+++ b/pkgs/by-name/zs/zsh-you-should-use/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchFromGitHub, gitUpdater }:
+{ lib, stdenvNoCC, ncurses, fetchFromGitHub, gitUpdater }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-you-should-use";
@@ -14,6 +14,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   strictDeps = true;
   dontBuild = true;
 
+  postPatch = ''
+    substituteInPlace you-should-use.plugin.zsh \
+      --replace-fail "tput" "${lib.getExe' ncurses "tput"}"
+  '';
+
   installPhase = ''
     install -D you-should-use.plugin.zsh $out/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh
   '';
