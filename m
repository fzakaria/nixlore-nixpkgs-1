From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts: remove with lib from meta
Date: Tue, 07 Jan 2025 17:34:28 +0000
Message-ID: <371863.patch.67e33c074065@nixpkgs.nixlore.dev>
In-Reply-To: <371863@nixpkgs.nixlore.dev>
References: <371863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371863/commits/67e33c074065a9eedc9135032098a471c7fce665
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 maintainers/scripts/nixpkgs-lint.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/nixpkgs-lint.nix b/maintainers/scripts/nixpkgs-lint.nix
index 8c67c4b6edb1..fe9c77408915 100644
--- a/maintainers/scripts/nixpkgs-lint.nix
+++ b/maintainers/scripts/nixpkgs-lint.nix
@@ -28,10 +28,10 @@ stdenv.mkDerivation {
     wrapProgram $out/bin/nixpkgs-lint --set PERL5LIB $PERL5LIB
   '';
 
-  meta = with lib; {
-    maintainers = [ maintainers.eelco ];
+  meta = {
+    maintainers = [ lib.maintainers.eelco ];
     description = "A utility for Nixpkgs contributors to check Nixpkgs for common errors";
     mainProgram = "nixpkgs-lint";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
