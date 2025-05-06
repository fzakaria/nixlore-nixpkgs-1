From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:45 +0000
Message-ID: <404690.patch.751c9f860635@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/751c9f860635c0391f5cc8d7e4ffc950a30467dc
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index f562e4bc145e..8104a3040f3a 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -11,9 +11,11 @@ stdenv.mkDerivation {
   pname = "doas-keepenv";
   version = "1.0";
 
-  src = fetchurl {
-    url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/${version}.tar.gz";
-    sha256 = "sha256:15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
+  src = fetchFromGitHub {
+    owner = "stas-badzi";
+    repo = "doas-keepenv";
+    tag = "${version};
+    sha256 = "15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
   };
 
   buildInputs = [
