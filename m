From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.watchdog: remove ineffective test deselection
Date: Sun, 13 Jul 2025 19:14:21 +0000
Message-ID: <424888.patch.01265f2bc2ba@nixpkgs.nixlore.dev>
In-Reply-To: <424888@nixpkgs.nixlore.dev>
References: <424888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424888/commits/01265f2bc2baa225b39cab781ccb56cec9ce1ba7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45b0175c7865e31bb1c1ffa2afc925c3a2acdd89)
---
 pkgs/development/python-modules/watchdog/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index a577eb617c0b..5742b9049bff 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -76,8 +76,6 @@ buildPythonPackage rec {
       "--deselect=tests/test_fsevents.py::test_watchdog_recursive"
       # SystemError: Cannot start fsevents stream. Use a kqueue or polling observer...
       "--deselect=tests/test_fsevents.py::test_add_watch_twice"
-      # fsevents:fsevents.py:318 Unhandled exception in FSEventsEmitter
-      "--deselect=ests/test_fsevents.py::test_recursive_check_accepts_relative_paths"
       # gets stuck
       "--deselect=tests/test_fsevents.py::test_converting_cfstring_to_pyunicode"
     ];
