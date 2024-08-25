From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.elisp-ffi: install the compiled native binary
Date: Sun, 25 Aug 2024 00:32:00 +0000
Message-ID: <337131.patch.285cbff73da9@nixpkgs.nixlore.dev>
In-Reply-To: <337131@nixpkgs.nixlore.dev>
References: <337131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337131/commits/285cbff73da9fefcc2ee5c815b4071031fa0f367
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/elisp-ffi/package.nix      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
index 23bc76eaa525..59e0b6b03fae 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
@@ -9,6 +9,7 @@
 
 melpaBuild {
   pname = "elisp-ffi";
+  ename = "ffi";
   version = "1.0.0-unstable-2017-05-18";
 
   src = fetchFromGitHub {
@@ -18,12 +19,13 @@ melpaBuild {
     hash = "sha256-StOezQEnNTjRmjY02ub5FRh59aL6gWfw+qgboz0wF94=";
   };
 
+  files = ''(:defaults "ffi-glue")'';
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ libffi ];
 
   preBuild = ''
-    mv ffi.el elisp-ffi.el
     make CXX=$CXX
   '';
 
