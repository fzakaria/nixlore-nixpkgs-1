From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipx: fix test failure
Date: Sun, 14 Jan 2024 16:19:50 +0000
Message-ID: <280960.patch.2952f4a579e8@nixpkgs.nixlore.dev>
In-Reply-To: <280960@nixpkgs.nixlore.dev>
References: <280960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280960/commits/2952f4a579e8f32d64ead60bfd7d71f762778b57
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build which is currently failing.
See: https://hydra.nixos.org/job/nixpkgs/trunk/pipx.x86_64-linux
---
 pkgs/development/python-modules/pipx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index ae575ec0a263..330abf560fb7 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -10,6 +10,7 @@
 , pytestCheckHook
 , pythonOlder
 , userpath
+, git
 }:
 
 buildPythonPackage rec {
@@ -41,6 +42,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    git
   ];
 
   preCheck = ''
