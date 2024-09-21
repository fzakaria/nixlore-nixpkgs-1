From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyfronius: mark as broken
Date: Sat, 21 Sep 2024 21:53:51 +0000
Message-ID: <343593.patch.4b8d36625e73@nixpkgs.nixlore.dev>
In-Reply-To: <343593@nixpkgs.nixlore.dev>
References: <343593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343593/commits/4b8d36625e73fa250e9122f69af3c72ceb501530
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing with aiohttp 3.10.x
https://github.com/nielstron/pyfronius/issues/18
---
 pkgs/development/python-modules/pyfronius/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyfronius/default.nix b/pkgs/development/python-modules/pyfronius/default.nix
index 98081c9ca872..c5cf2f3512b1 100644
--- a/pkgs/development/python-modules/pyfronius/default.nix
+++ b/pkgs/development/python-modules/pyfronius/default.nix
@@ -36,5 +36,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/nielstron/pyfronius/releases/tag/release-${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    # https://github.com/nielstron/pyfronius/issues/18
+    broken = versionAtLeast aiohttp.version "3.10.1";
   };
 }
