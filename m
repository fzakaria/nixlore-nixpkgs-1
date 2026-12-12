From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] world-wall-clock: fix invalid urwid import
Date: Sat, 12 Dec 2026 15:02:56 +0000
Message-ID: <601390.patch.a487a92cb191@nixpkgs.nixlore.dev>
In-Reply-To: <601390@nixpkgs.nixlore.dev>
References: <601390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601390/commits/a487a92cb191c748cf2af48a1a777b593e1e2404
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/world-wall-clock/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
index ce3ffd2985c8..4bc362e8edd9 100644
--- a/pkgs/by-name/wo/world-wall-clock/package.nix
+++ b/pkgs/by-name/wo/world-wall-clock/package.nix
@@ -16,6 +16,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-gwJvoXSq8H+sMTyBEA1N+KxnkGxyt5Ev+V3awCBiILg=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_wwclock.py \
+      --replace-fail "import urwid.html_fragment" "import urwid.display.html_fragment"
+  '';
+
   build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
