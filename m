From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ytfzf: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:51 +0000
Message-ID: <600997.patch.f83bb1f7bd0d@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/f83bb1f7bd0d3b5aabaf34492841a51f01441237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytfzf/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/yt/ytfzf/package.nix b/pkgs/by-name/yt/ytfzf/package.nix
index 2b39e1eb476d..c3bb3bac6a12 100644
--- a/pkgs/by-name/yt/ytfzf/package.nix
+++ b/pkgs/by-name/yt/ytfzf/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   curl,
   dmenu,
@@ -25,8 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rwCVOdu9UfTArISt8ITQtLU4Gj2EZd07bcFKvxXQ7Bc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebangs of the wrapped ytfzf and the addons
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
 
   installFlags = [
