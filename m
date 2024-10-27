From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Update pkgs/by-name/yu/yuki-iptv/package.nix
Date: Sun, 27 Oct 2024 15:56:51 +0000
Message-ID: <351691.patch.e7e8bbc42dbb@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/e7e8bbc42dbb319113d9600433014252c099944a
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
index a6a94a86cdd3..6235bd7ba0e2 100644
--- a/pkgs/by-name/yu/yuki-iptv/package.nix
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -15,9 +15,12 @@ stdenv.mkDerivation rec {
   pname = "yuki-iptv";
   version = "0.0.15";
 
-  src = fetchurl {
-    url = "https://codeberg.org/liya/yuki-iptv/archive/${version}.tar.gz";
-    sha256 = "sha256-8u8KoabExVqyj8ohGUl28SqIJYGfNLNl/tyHM9gwX88=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "liya";
+    repo = "yuki-iptv";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "";
   };
 
   buildInputs = [
