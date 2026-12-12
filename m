From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wikiman: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:05:19 +0000
Message-ID: <601204.patch.867016654daf@nixpkgs.nixlore.dev>
In-Reply-To: <601204@nixpkgs.nixlore.dev>
References: <601204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601204/commits/867016654dafacc69ff00312610546bff0fed12d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wikiman/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wi/wikiman/package.nix b/pkgs/by-name/wi/wikiman/package.nix
index 4f7742b6e112..f9f42ef7e505 100644
--- a/pkgs/by-name/wi/wikiman/package.nix
+++ b/pkgs/by-name/wi/wikiman/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
 
+  bashNonInteractive,
   fzf,
   ripgrep,
   gawk,
@@ -26,8 +27,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   patches = [ ./fix-paths.patch ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebangs of the wrapped wikiman, the sources scripts and widget.bash
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
   postInstall = ''
