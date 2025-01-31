From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.branca: temporary disable iframe test
Date: Fri, 31 Jan 2025 11:29:46 +0000
Message-ID: <378255.patch.f9ba40138ad4@nixpkgs.nixlore.dev>
In-Reply-To: <378255@nixpkgs.nixlore.dev>
References: <378255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378255/commits/f9ba40138ad44f026d89b1be079d29fca0716540
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/branca/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/branca/default.nix b/pkgs/development/python-modules/branca/default.nix
index 93ec028fb3e1..d78dbd849c0a 100644
--- a/pkgs/development/python-modules/branca/default.nix
+++ b/pkgs/development/python-modules/branca/default.nix
@@ -42,6 +42,11 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Some tests require a browser
     "tests/test_utilities.py"
+
+    # Temporary fix for selenium packaging issue.
+    # https://github.com/SeleniumHQ/selenium/pull/14823
+    # Drop when selenium 4.28.0 is merged.
+    "tests/test_iframe.py"
   ];
 
   disabledTests = [
