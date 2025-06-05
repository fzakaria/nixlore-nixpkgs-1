From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: fix cargo config duplicate target keys
Date: Thu, 05 Jun 2025 08:15:28 +0000
Message-ID: <414166.patch.6bf933ad6f14@nixpkgs.nixlore.dev>
In-Reply-To: <414166@nixpkgs.nixlore.dev>
References: <414166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414166/commits/6bf933ad6f14a35452a7003dc6274799d6f67f2c
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d66804b07ab7..f4fda7981fc7 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -113,10 +113,12 @@
               if pkgsTargetTarget.stdenv.targetPlatform.isStatic then "+" else "-"
             }crt-static" ]
           ''
-          + ''
-            [target."${stdenv.hostPlatform.rust.rustcTarget}"]
-            "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
-          '';
+          +
+            lib.optionalString (stdenv.hostPlatform.rust.rustcTarget != stdenv.targetPlatform.rust.rustcTarget)
+              ''
+                [target."${stdenv.hostPlatform.rust.rustcTarget}"]
+                "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+              '';
       };
       passthru.tests =
         {
