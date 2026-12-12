From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] git-octopus: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:47:03 +0000
Message-ID: <601280.patch.878e553fde4c@nixpkgs.nixlore.dev>
In-Reply-To: <601280@nixpkgs.nixlore.dev>
References: <601280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601280/commits/878e553fde4cc6a7a78817b522bef57a942c6d9d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-octopus/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/git-octopus/package.nix b/pkgs/by-name/gi/git-octopus/package.nix
index 5bdf62ddc017..e0902bbab5a1 100644
--- a/pkgs/by-name/gi/git-octopus/package.nix
+++ b/pkgs/by-name/gi/git-octopus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   git,
   perl,
   makeWrapper,
@@ -13,8 +14,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "prefix=$(out)" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebangs of git-octopus, git-conflict and git-apply-conflict-resolution
+  buildInputs = [ bashNonInteractive ];
+
   # perl provides shasum
   postInstall = ''
     for f in $out/bin/*; do
