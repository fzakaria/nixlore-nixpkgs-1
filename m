From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] offpunk: remove broken passthru.tests.version check
Date: Thu, 16 Nov 2023 14:57:29 +0000
Message-ID: <267903.patch.b406b820ed99@nixpkgs.nixlore.dev>
In-Reply-To: <267903@nixpkgs.nixlore.dev>
References: <267903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267903/commits/b406b820ed998c90593b186a4a2c78a5cbe56df4
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://todo.sr.ht/~lioploum/offpunk/27
---
 pkgs/applications/networking/browsers/offpunk/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
index 1d60a4b96e07..9caeb0f075a4 100644
--- a/pkgs/applications/networking/browsers/offpunk/default.nix
+++ b/pkgs/applications/networking/browsers/offpunk/default.nix
@@ -50,8 +50,6 @@ python3Packages.buildPythonPackage rec {
     installManPage man/*.1
   '';
 
-  passthru.tests.version = testers.testVersion { package = offpunk; };
-
   meta = with lib; {
     description = "An Offline-First browser for the smolnet ";
     homepage = src.meta.homepage;
