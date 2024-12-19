From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape-with-extensions: actually use all extensions by default
Date: Thu, 19 Dec 2024 13:46:05 +0000
Message-ID: <366537.patch.eb43c10b09aa@nixpkgs.nixlore.dev>
In-Reply-To: <366537@nixpkgs.nixlore.dev>
References: <366537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366537/commits/eb43c10b09aa53c6cc66383bca97065bf1799bce
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mechanism to include all extensions by default in
inkscape-with-extensions relied on [] == null, which is false. This
comparison is fixed, now including all extensions by default.
---
 pkgs/applications/graphics/inkscape/with-extensions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/with-extensions.nix b/pkgs/applications/graphics/inkscape/with-extensions.nix
index 7970cdfb89a4..debfabcfa7d7 100644
--- a/pkgs/applications/graphics/inkscape/with-extensions.nix
+++ b/pkgs/applications/graphics/inkscape/with-extensions.nix
@@ -11,7 +11,7 @@ let
   allExtensions = lib.filter (pkg: lib.isDerivation pkg && !pkg.meta.broken or false) (
     lib.attrValues inkscape-extensions
   );
-  selectedExtensions = if inkscapeExtensions == null then allExtensions else inkscapeExtensions;
+  selectedExtensions = if inkscapeExtensions == [ ] then allExtensions else inkscapeExtensions;
 in
 
 symlinkJoin {
