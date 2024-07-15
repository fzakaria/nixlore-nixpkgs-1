From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] python311Packages.aplpy: mark as broken
Date: Mon, 15 Jul 2024 18:08:34 +0000
Message-ID: <327444.patch.a75a635ecae2@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444/commits/a75a635ecae236aa140e4348ee18789b08d00080
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aplpy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
index f786f70b0c8a..5869fd85e308 100644
--- a/pkgs/development/python-modules/aplpy/default.nix
+++ b/pkgs/development/python-modules/aplpy/default.nix
@@ -81,5 +81,9 @@ buildPythonPackage rec {
     homepage = "http://aplpy.github.io";
     license = licenses.mit;
     maintainers = with maintainers; [ smaret ];
+    # Tests fail due to expired matplotlib deprecations:
+    #
+    # > (`matplotlib.cm' has no attribute 'get_cmap'`)
+    broken = true;
   };
 }
