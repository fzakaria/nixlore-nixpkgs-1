From: "Sami Liedes" <sami.liedes@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.watchdog: Disable failing test (too many open files)
Date: Thu, 12 Jun 2025 13:28:36 +0000
Message-ID: <416145.patch.a75cc5d05495@nixpkgs.nixlore.dev>
In-Reply-To: <416145@nixpkgs.nixlore.dev>
References: <416145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416145/commits/a75cc5d05495b0eaff3dc2f2720919e06e4c9e59
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchdog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index a577eb617c0b..8d94ba4be191 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
       "--deselect=tests/test_emitter.py::test_close"
       # assert cap.out.splitlines(keepends=False).count('+++++ 0') == 2 != 3
       "--deselect=tests/test_0_watchmedo.py::test_auto_restart_on_file_change_debounce"
+      # OSError: Too many open files (opens 2048 files)
+      "--deselect=tests/test_inotify_c.py::test_select_fd"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
       # fails to stop process in teardown
