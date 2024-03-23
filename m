From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aggdraw: fix build for Python 3.12
Date: Sat, 23 Mar 2024 21:16:49 +0000
Message-ID: <298455.patch.61713dc0b51e@nixpkgs.nixlore.dev>
In-Reply-To: <298455@nixpkgs.nixlore.dev>
References: <298455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298455/commits/61713dc0b51e086a0614949c218ff91d5d9d4614
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aggdraw/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aggdraw/default.nix b/pkgs/development/python-modules/aggdraw/default.nix
index ef44979c4394..6c0b0b896ce4 100644
--- a/pkgs/development/python-modules/aggdraw/default.nix
+++ b/pkgs/development/python-modules/aggdraw/default.nix
@@ -30,6 +30,11 @@ buildPythonPackage rec {
       url = "https://github.com/pytroll/aggdraw/commit/157ed49803567e8c3eeb7dfeff4c116db35747f7.patch";
       hash = "sha256-QSzpO90u5oSBWUzehRFbXgZ1ApEfLlfp11MUx6w11aI=";
     })
+    # Use non-deprecated Unicode APIs, which is needed for compatibility with Python 3.12.
+    (fetchpatch {
+      url = "https://github.com/pytroll/aggdraw/commit/367075ccdc65a0da1efb4032c2ee008d7bee915b.patch";
+      hash = "sha256-sPH7X1b5h7GJVleTytqBW59aY2mY0a/4yF2+2YgzKTg=";
+    })
   ];
 
   nativeBuildInputs = [
