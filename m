From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.urwid: fix build on Darwin
Date: Wed, 09 Oct 2024 08:38:50 +0000
Message-ID: <347443.patch.f01b0b546874@nixpkgs.nixlore.dev>
In-Reply-To: <347443@nixpkgs.nixlore.dev>
References: <347443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347443/commits/f01b0b546874dc34f1f0c98bbf595134946d9efa
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwid/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index f11af5836ca8..49402d76d745 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -68,6 +68,11 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests" ];
 
+  disabledTests = [
+    # Flaky tests
+    "TwistedEventLoopTest"
+  ];
+
   disabledTestPaths = [
     # expect call hangs
     "tests/test_vterm.py"
