From: =?utf-8?q?Sandro_Stiki=C4=87?= <sandro@stikic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump zola to 0.19.1
Date: Fri, 26 Jul 2024 02:34:45 +0000
Message-ID: <330052.patch.135f60909b98@nixpkgs.nixlore.dev>
In-Reply-To: <330052@nixpkgs.nixlore.dev>
References: <330052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330052/commits/135f60909b9845fed71b2f624b4a3fa226a88e5d
X-GitHub-Login: opeik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zola/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zo/zola/package.nix b/pkgs/by-name/zo/zola/package.nix
index 2b25b1fd346b..f51e4251803e 100644
--- a/pkgs/by-name/zo/zola/package.nix
+++ b/pkgs/by-name/zo/zola/package.nix
@@ -12,16 +12,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "zola";
-  version = "0.18.0";
+  version = "0.19.1";
 
-  src = fetchFromGitHub {
-    owner = "getzola";
-    repo = "zola";
-    rev = "v${version}";
-    hash = "sha256-kNlFmCqWEfU2ktAMxXNKe6dmAV25voHjHYaovBYsOu8=";
+  src = builtins.fetchGit {
+    url = "https://github.com/getzola/zola";
+    ref = "refs/tags/v${version}";
+    rev = "041da029eedbca30c195bc9cd8c1acf89b4f60c0";
   };
 
-  cargoHash = "sha256-JWYuolHh/qdWF+i6WTgz/uDrkQ6V+SDFhEzGGkUA0E4=";
+  cargoHash = "sha256-Q2Zx00Gf89TJcsOFqkq0b4e96clv/CLQE51gGONZZl0=";
 
   nativeBuildInputs = [
     pkg-config
