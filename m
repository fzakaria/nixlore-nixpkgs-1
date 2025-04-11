From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: remove electron's headers from runtime closure
Date: Fri, 11 Apr 2025 10:13:04 +0000
Message-ID: <397904.patch.9f727c812451@nixpkgs.nixlore.dev>
In-Reply-To: <397904@nixpkgs.nixlore.dev>
References: <397904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397904/commits/9f727c812451afd6c462dbe95002344965704faa
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logseq/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
index d43156a5b75a..dccb3963563e 100644
--- a/pkgs/by-name/lo/logseq/package.nix
+++ b/pkgs/by-name/lo/logseq/package.nix
@@ -209,8 +209,9 @@ stdenv.mkDerivation (finalAttrs: {
     npm rebuild --verbose
 
     # remove most references to electron.headers
-    # TODO: track down the remaining references
-    find node_modules -type f \( -name "*.target.mk" -o -name "config.gypi" -o -name "Makefile" \) -delete
+    shopt -s globstar
+    rm -r node_modules/**/{*.target.mk,config.gypi,Makefile,Release/.deps}
+    shopt -u globstar
 
     popd
 
