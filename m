From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openmw: Add workaround for not detecting the openmw version
Date: Sun, 03 Nov 2024 09:58:34 +0000
Message-ID: <353324.patch.66f2b5f94721@nixpkgs.nixlore.dev>
In-Reply-To: <353324@nixpkgs.nixlore.dev>
References: <353324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353324/commits/66f2b5f94721963fa935e70ce580d45a87541b04
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmod/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 676d2338e3f1..19a0a8bd4774 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -125,8 +125,9 @@ python3Packages.buildPythonApplication {
     cp ${portmod-rust}/lib/libportmod.so $out/${python3Packages.python.sitePackages}/portmodlib/portmod.so
 
     makeWrapperArgs+=("--prefix" "GIT_SSL_CAINFO" ":" "${cacert}/etc/ssl/certs/ca-bundle.crt" \
-      "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs }" \
-      "--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath extra-libs }")
+      "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs}" \
+      "--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath extra-libs }" \
+      "--set-default" "OPENMW_VERSION_FILE" "${openmw}/share/games/openmw/resources/version")
   '';
 
   meta = with lib; {
