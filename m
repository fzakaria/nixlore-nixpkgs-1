From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: defaultUnpack: add .tar.lz as supported filetype
Date: Fri, 13 Sep 2024 22:12:08 +0000
Message-ID: <341678.patch.9fd58eb88823@nixpkgs.nixlore.dev>
In-Reply-To: <341678@nixpkgs.nixlore.dev>
References: <341678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341678/commits/9fd58eb88823fab62e444220ce578cd4c73282c0
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 5502346acb42..aee15970f4a5 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1209,7 +1209,7 @@ _defaultUnpack() {
     else
 
         case "$fn" in
-            *.tar.xz | *.tar.lzma | *.txz)
+            *.tar.xz | *.tar.lz | *.tar.lzma | *.txz)
                 # Don't rely on tar knowing about .xz.
                 # Additionally, we have multiple different xz binaries with different feature sets in different
                 # stages. The XZ_OPT env var is only used by the full "XZ utils" implementation, which supports
