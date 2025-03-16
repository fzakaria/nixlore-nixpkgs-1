From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.watchdog: fix `checkPhase` on sandboxed Darwin
Date: Sun, 16 Mar 2025 21:11:12 +0000
Message-ID: <390494.patch.be131abca16b@nixpkgs.nixlore.dev>
In-Reply-To: <390494@nixpkgs.nixlore.dev>
References: <390494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390494/commits/be131abca16b1dcb96551d20d2f27e23258d4f78
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

watchdog defaults to the FSEvents backend on macOS [1]. Update the
sandbox profile to allow access to the FSEvents API, which allows
the corresponding tests to pass with the sandbox enabled.

[1]: https://python-watchdog.readthedocs.io/en/stable/installation.html#supported-platforms-and-caveats
---
 pkgs/development/python-modules/watchdog/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index e91fc76add79..67a0f04c6c1d 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -78,6 +78,10 @@ buildPythonPackage rec {
     "tests/test_fsevents.py::test_converting_cfstring_to_pyunicode"
   ];
 
+  sandboxProfile = ''
+    (allow mach-lookup (global-name "com.apple.FSEvents"))
+  '';
+
   pythonImportsCheck = [ "watchdog" ];
 
   meta = with lib; {
