From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-quick-stats: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:11:21 +0000
Message-ID: <601301.patch.4cbf07870da2@nixpkgs.nixlore.dev>
In-Reply-To: <601301@nixpkgs.nixlore.dev>
References: <601301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601301/commits/4cbf07870da2b7cba6286b51d747370455bfeac5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-quick-stats/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/git-quick-stats/package.nix b/pkgs/by-name/gi/git-quick-stats/package.nix
index cc8277a5aa39..3cbcdafe28bf 100644
--- a/pkgs/by-name/gi/git-quick-stats/package.nix
+++ b/pkgs/by-name/gi/git-quick-stats/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   gawk,
   git,
@@ -22,8 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-QWWIRhQ7OYtNoaApb+6B80NASngsjcZL7whpQF2Lpus=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of git-quick-stats
+  buildInputs = [ bashNonInteractive ];
+
   installFlags = [
     "PREFIX=${placeholder "out"}"
   ];
