From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.el-easydraw: move gzip to propagatedUserEnvPkgs
Date: Wed, 17 Jul 2024 12:57:33 +0000
Message-ID: <327907.patch.ac8eb050fa42@nixpkgs.nixlore.dev>
In-Reply-To: <327907@nixpkgs.nixlore.dev>
References: <327907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327907/commits/ac8eb050fa426fdb4946b0f6c23811ea6c3d7165
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gzip is only needed at runtime.  It is not needed at build time.
---
 .../elisp-packages/manual-packages/el-easydraw/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix
index c72a4778f7de..448eb01f802a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix
@@ -17,7 +17,7 @@ melpaBuild {
     hash = "sha256-CbcI1mmghc3HObg80bjScVDcJ1DHx9aX1WP2HlhAshs=";
   };
 
-  packageRequires = [ gzip ];
+  propagatedUserEnvPkgs = [ gzip ];
 
   files = ''(:defaults "msg")'';
 
