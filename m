From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] tests.hardeningFlags: use --nobranchprotection for hardening-check
Date: Sun, 20 Apr 2025 22:25:11 +0000
Message-ID: <400408.patch.c4bc9401957e@nixpkgs.nixlore.dev>
In-Reply-To: <400408@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408/commits/c4bc9401957e4ee1c773c1e7d670ce34c95f9780
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introduced with new debian-devscripts
---
 pkgs/test/cc-wrapper/hardening.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index 2124b58d340d..5ae8a0196873 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -116,7 +116,7 @@ let
       (
         ''
           if ${lib.optionalString (!expectFailure) "!"} {
-            hardening-check --nocfprotection \
+            hardening-check --nocfprotection --nobranchprotection \
               ${lib.optionalString ignoreBindNow "--nobindnow"} \
               ${lib.optionalString ignoreFortify "--nofortify"} \
               ${lib.optionalString ignorePie "--nopie"} \
