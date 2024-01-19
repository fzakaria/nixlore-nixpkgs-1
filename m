From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] libdeltachat: add deltachat-desktop to passthru.tests
Date: Fri, 19 Jan 2024 00:09:54 +0000
Message-ID: <281912.patch.6197fbf7ece0@nixpkgs.nixlore.dev>
In-Reply-To: <281912@nixpkgs.nixlore.dev>
References: <281912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281912/commits/6197fbf7ece01ca1af2510f0a52241f2938beb9d
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d07bce0acb0b90e9e0cfc8c9df6183adc294f66f)
---
 pkgs/development/libraries/libdeltachat/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
index 23046ccd2e10..11e34045c36f 100644
--- a/pkgs/development/libraries/libdeltachat/default.nix
+++ b/pkgs/development/libraries/libdeltachat/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cargo
 , cmake
+, deltachat-desktop
 , deltachat-repl
 , openssl
 , perl
@@ -81,7 +82,7 @@ in stdenv.mkDerivation rec {
   passthru = {
     inherit cargoLock;
     tests = {
-      inherit deltachat-repl;
+      inherit deltachat-desktop deltachat-repl;
       python = python3.pkgs.deltachat;
     };
   };
