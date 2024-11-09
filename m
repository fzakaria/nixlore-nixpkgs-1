From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.yowsup: refactor
Date: Sat, 09 Nov 2024 06:19:34 +0000
Message-ID: <354690.patch.83d18d4dc3ee@nixpkgs.nixlore.dev>
In-Reply-To: <354690@nixpkgs.nixlore.dev>
References: <354690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354690/commits/83d18d4dc3ee6264a6fd9dfc1af20753e1a0d39f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yowsup/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
index 6667fe9ebfe4..75b05e352d0e 100644
--- a/pkgs/development/python-modules/yowsup/default.nix
+++ b/pkgs/development/python-modules/yowsup/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tgalal";
     repo = "yowsup";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     sha256 = "1pz0r1gif15lhzdsam8gg3jm6zsskiv2yiwlhaif5rl7lv3p0v7q";
   };
 
@@ -51,11 +51,11 @@ buildPythonPackage rec {
     six
   ] ++ lib.optionals (!pythonOlder "3.12") [ pyasyncore ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/tgalal/yowsup";
     description = "Python WhatsApp library";
     mainProgram = "yowsup-cli";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
