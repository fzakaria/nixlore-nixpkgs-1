From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81: fix builds on darwin archs
Date: Thu, 01 Feb 2024 13:14:14 +0000
Message-ID: <285542.patch.7465c6a214c3@nixpkgs.nixlore.dev>
In-Reply-To: <285542@nixpkgs.nixlore.dev>
References: <285542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285542/commits/7465c6a214c34be203e293507b98b0351a2f4143
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 751a13b34ce7..25d5cedf02c6 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -381,6 +381,14 @@ lib.makeScope pkgs.newScope (self: with self; {
               ];
             })
           ];
+          NIX_CFLAGS_COMPILE = if
+            lib.versionOlder php.version "8.2"
+            && lib.versionAtLeast php.version "8.1"
+            && pkgs.stdenv.cc.isClang
+            then
+              " -Wno-compare-distinct-pointer-types -Wno-incompatible-function-pointer-types -Wno-incompatible-pointer-types-discards-qualifiers"
+            else
+              "";
         }
         {
           name = "enchant";
