From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] offpunk: remove broken passthru.tests.version check
Date: Thu, 16 Nov 2023 12:29:04 +0000
Message-ID: <267881.patch.e2c704f5121e@nixpkgs.nixlore.dev>
In-Reply-To: <267881@nixpkgs.nixlore.dev>
References: <267881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267881/commits/e2c704f5121e596796240dc986628cd63fe053a1
X-GitHub-Login: Siroj42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://todo.sr.ht/~lioploum/offpunk/27
---
 pkgs/applications/networking/browsers/offpunk/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
index 4d2cdf69d740..e0814a43ef8a 100644
--- a/pkgs/applications/networking/browsers/offpunk/default.nix
+++ b/pkgs/applications/networking/browsers/offpunk/default.nix
@@ -52,8 +52,6 @@ python3Packages.buildPythonPackage rec {
     installManPage man/*.1
   '';
 
-  passthru.tests.version = testers.testVersion { package = offpunk; };
-
   meta = with lib; {
     description = "An Offline-First browser for the smolnet ";
     homepage = src.meta.homepage;
