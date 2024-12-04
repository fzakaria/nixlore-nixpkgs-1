From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] php84Extensions.rrd: fix build inputs after strictDeps = true
Date: Wed, 04 Dec 2024 19:43:53 +0000
Message-ID: <361855.patch.5758e5bf2d02@nixpkgs.nixlore.dev>
In-Reply-To: <361855@nixpkgs.nixlore.dev>
References: <361855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361855/commits/5758e5bf2d022195cbb5d8a73148c184ca4bb9c6
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/rrd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/rrd/default.nix b/pkgs/development/php-packages/rrd/default.nix
index 6df71d4be53e..4b5aa83a09ab 100644
--- a/pkgs/development/php-packages/rrd/default.nix
+++ b/pkgs/development/php-packages/rrd/default.nix
@@ -11,9 +11,12 @@ buildPecl {
   version = "2.0.3";
   hash = "sha256-pCFh5YzcioU7cs/ymJidy96CsPdkVt1ZzgKFTJK3MPc=";
 
+  buildInputs = [
+    rrdtool
+  ];
+
   nativeBuildInputs = [
     pkg-config
-    rrdtool
   ];
 
   meta = {
