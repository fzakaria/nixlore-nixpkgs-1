From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.graper: fix build
Date: Sun, 09 Mar 2025 19:52:36 +0000
Message-ID: <388516.patch.d5cf10fb90cc@nixpkgs.nixlore.dev>
In-Reply-To: <388516@nixpkgs.nixlore.dev>
References: <388516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388516/commits/d5cf10fb90cc3cea04a4ca241cce4cf2f800ea1d
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 101433bfe70e..fc1a05996893 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1295,6 +1295,13 @@ let
       '';
     });
 
+    graper = old.graper.overrideAttrs (attrs: {
+      postPatch = ''
+        substituteInPlace "src/Makevars" \
+          --replace-fail "CXX_STD=CXX11" "CXX_STD=CXX14"
+      '';
+    });
+
    ocf = old.ocf.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
