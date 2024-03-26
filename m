From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Avoid top-level `with ...;` in pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
Date: Tue, 26 Mar 2024 16:21:27 +0000
Message-ID: <299241.patch.281c097fe30a@nixpkgs.nixlore.dev>
In-Reply-To: <299241@nixpkgs.nixlore.dev>
References: <299241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299241/commits/281c097fe30a743e8c7b21e706292eb76c86bb5e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules-obsolete/openssl-lib-marked.nix           | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix b/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
index 186ef14b4068..9ad7db24f144 100644
--- a/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
+++ b/pkgs/development/lisp-modules-obsolete/openssl-lib-marked.nix
@@ -1,4 +1,9 @@
-with import ../../../default.nix {};
+let
+  pkgs = import ../../../default.nix {};
+
+  inherit (pkgs) openssl runCommand lib;
+in
+
 runCommand "openssl-lib-marked" {} ''
   mkdir -p "$out/lib"
   for lib in ssl crypto; do
