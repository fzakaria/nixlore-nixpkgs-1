From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yarn2nix: fix "Incomplete URL substring sanitization"
Date: Tue, 17 Sep 2024 13:31:38 +0000
Message-ID: <342541.patch.60550330ceaf@nixpkgs.nixlore.dev>
In-Reply-To: <342541@nixpkgs.nixlore.dev>
References: <342541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342541/commits/60550330ceaf6457c8a243d0e3bfc4048ec37805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'https://codeload.github.com' may be followed by an arbitrary host name.
---
 .../tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
index 3a5867a3d22c..c917005fd43c 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
@@ -46,7 +46,7 @@ async function fixPkgAddMissingSha1(pkg) {
 
   const [url, sha1] = pkg.resolved.split("#", 2);
 
-  if (sha1 || url.startsWith("https://codeload.github.com")) {
+  if (sha1 || url.startsWith("https://codeload.github.com/")) {
     return pkg;
   }
 
