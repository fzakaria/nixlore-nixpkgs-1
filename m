From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.shellcheck: specify script sourcepath
Date: Thu, 08 May 2025 10:31:22 +0000
Message-ID: <405192.patch.f85b04bd6f40@nixpkgs.nixlore.dev>
In-Reply-To: <405192@nixpkgs.nixlore.dev>
References: <405192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405192/commits/f85b04bd6f4048a820721ac8f5fa27d804fac830
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/shellcheck/tester.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/shellcheck/tester.nix b/pkgs/build-support/testers/shellcheck/tester.nix
index 7d1a372a5a60..80b702382bc3 100644
--- a/pkgs/build-support/testers/shellcheck/tester.nix
+++ b/pkgs/build-support/testers/shellcheck/tester.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
   checkPhase = ''
-    find "$src" -type f -print0 | xargs -0 shellcheck
+    find "$src" -type f -print0 | xargs -0 shellcheck --source-path="$src"
   '';
   installPhase = ''
     touch "$out"
