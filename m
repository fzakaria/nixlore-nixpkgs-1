From: "Linus Vettiger" <lv@vlot.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages_5.chickenEggs.lowdown: fix build
Date: Sat, 23 Nov 2024 15:47:07 +0000
Message-ID: <358471.patch.4ca66f6599ca@nixpkgs.nixlore.dev>
In-Reply-To: <358471@nixpkgs.nixlore.dev>
References: <358471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358471/commits/4ca66f6599ca50cf3c4e487b5f8fd623e8911996
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89ba4d2a77cff35568be6965b0921d97527d93b9)
---
 pkgs/development/compilers/chicken/5/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 876f41809f7a..586abb37b296 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -86,6 +86,13 @@ in
     (addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libinotify-kqueue) old)
     // lib.optionalAttrs stdenv.hostPlatform.isDarwin (addToCscOptions "-L -linotify" old);
   leveldb = addToBuildInputs pkgs.leveldb;
+  lowdown = old: {
+    # For some reason comparse version gets interpreted as 0.0.0
+    postPatch = ''
+      substituteInPlace lowdown.egg \
+        --replace-fail 'comparse "3"' 'comparse "0.0.0"'
+    '';
+  };
   magic = addToBuildInputs pkgs.file;
   mdh = old:
     (addToBuildInputs pkgs.pcre old)
