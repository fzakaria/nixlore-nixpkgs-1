From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/doc/modular-services: Use package attr in example
Date: Wed, 08 Jan 2025 15:34:37 +0000
Message-ID: <372170.patch.03c4d4bc6649@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170/commits/03c4d4bc664963b488ad575f1993890d8cd9a650
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a proper introduction it's really really hard to make sense of the examples, and where values come from; which are arbitrary, which are conventional, which are hard-coded into some part of the framework.

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
---
 nixos/doc/manual/development/modular-services.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
index 499716774ebb..62b1d9f2fa4f 100644
--- a/nixos/doc/manual/development/modular-services.md
+++ b/nixos/doc/manual/development/modular-services.md
@@ -31,8 +31,8 @@ So note that the default value of `system.services.<name>` is not a complete ser
 <!-- Not using typical example syntax, because reading this is *not* optional, and should it should not be folded closed. -->
 ```nix
 {
-  system.services.httpd = {
-    imports = [ nixpkgs.modules.services.foo ];
+  system.services.my-service-instance = {
+    imports = [ pkgs.some-application.services.some-service-module ];
     foo.settings = {
       # ...
     };
