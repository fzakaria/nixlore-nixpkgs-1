From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] php81: 8.1.27 -> 8.1.28, fix CVE-2024-2756, CVE-2024-3096
Date: Sat, 13 Apr 2024 07:31:29 +0000
Message-ID: <303793.patch.77e9de368a0d@nixpkgs.nixlore.dev>
In-Reply-To: <303793@nixpkgs.nixlore.dev>
References: <303793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303793/commits/77e9de368a0d6eaa618672816be28a8bc36952a6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://news-web.php.net/php.announce/425
(cherry picked from commit d12c76c716f4494ff3b95b3e0d5977b267285baa)
---
 pkgs/development/interpreters/php/8.1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
index 3082f8b85b62..a8141d278600 100644
--- a/pkgs/development/interpreters/php/8.1.nix
+++ b/pkgs/development/interpreters/php/8.1.nix
@@ -1,9 +1,9 @@
 { callPackage, ... }@_args:
 
 let
-  base = callPackage ./generic.nix (_args // {
-    version = "8.1.27";
-    hash = "sha256-oV/XPqRPLfMLB9JHhuB9GUiw6j7tC4uEVzXVANwov/E=";
+  base = callPackage ./generic.nix ((removeAttrs _args [ "fetchpatch" ]) // {
+    version = "8.1.28";
+    hash = "sha256-i+RQCW4BU8R9dThOfdWVzIl/HVPOAGBwjOlYm8wxQe4=";
   });
 in
 base.withExtensions ({ all, ... }: with all; ([
