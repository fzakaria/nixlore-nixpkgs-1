From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valhalla: fix `tests` eval
Date: Sun, 31 Dec 2023 09:47:38 +0000
Message-ID: <277880.patch.a41c9c0e8444@nixpkgs.nixlore.dev>
In-Reply-To: <277880@nixpkgs.nixlore.dev>
References: <277880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277880/commits/a41c9c0e8444b2098fd34029f953790a075634a0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `pkgConfigModules` test fails to evaluate as:

    $ nix build --no-link -f. valhalla.tests
    error:
       error: attribute 'pkgConfigModules' missing
---
 pkgs/development/libraries/valhalla/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
index bfd23747db0a..b3cb46fe910e 100644
--- a/pkgs/development/libraries/valhalla/default.nix
+++ b/pkgs/development/libraries/valhalla/default.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://valhalla.readthedocs.io/";
     license = licenses.mit;
     maintainers = [ maintainers.Thra11 ];
+    pkgConfigModules = [ "libvalhalla" ];
     platforms = platforms.linux;
   };
 })
