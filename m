From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/59] rPackages.bandle: fix build
Date: Fri, 28 Feb 2025 22:53:04 +0000
Message-ID: <385925.patch.a83305a9934b@nixpkgs.nixlore.dev>
In-Reply-To: <385925@nixpkgs.nixlore.dev>
References: <385925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385925/commits/a83305a9934b172ba9be1e704167dccd18100d86
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 890112c4d635..9f26d36849cb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1267,6 +1267,14 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    bandle = old.bandle.overrideAttrs (attrs: {
+      postPatch = ''
+        # https://code.bioconductor.org/browse/bandle/commit/e8f7aaa29c1ba772cee5d51e09b1f500bfee44b8
+        substituteInPlace "src/Makevars" \
+          --replace-fail "CXX_STD = CXX11" "CXX_STD = CXX14"
+      '';
+    });
+
    ocf = old.ocf.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
