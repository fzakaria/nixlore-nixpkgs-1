From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galleta: init at 20040505_1
Date: Sun, 14 Jan 2024 09:58:49 +0000
Message-ID: <280895.patch.168ad978d726@nixpkgs.nixlore.dev>
In-Reply-To: <280895@nixpkgs.nixlore.dev>
References: <280895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280895/commits/168ad978d726f8054b124ddea602a1d146731f76
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be checked in https://github.com/NixOS/nixpkgs/issues/81418

Please, backport it on 23.11 (stable).

Update pkgs/by-name/ga/galleta/package.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/by-name/ga/galleta/package.nix

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>

Update package.nix

Update package.nix

Update package.nix

(cherry picked from commit 7efe9fdbcac342b39d17daf4612e548fce8a4c97)
---
 pkgs/by-name/ga/galleta/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ga/galleta/package.nix

diff --git a/pkgs/by-name/ga/galleta/package.nix b/pkgs/by-name/ga/galleta/package.nix
new file mode 100644
index 000000000000..9127d5293c3c
--- /dev/null
+++ b/pkgs/by-name/ga/galleta/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "galleta";
+  version = "20040505_1";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/project/odessa/Galleta/${finalAttrs.version}/galleta_${finalAttrs.version}.zip";
+    hash = "sha256-tc5XLToyQZutb51ZoBlGWXDpsSqdJ89bjzJwY8kRncA=";
+  };
+
+  makeFlags = [
+    "-C src"
+  ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp bin/galleta $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Examine the contents of the IE's cookie files for forensic purposes";
+    mainProgram = "galleta";
+    homepage = "https://sourceforge.net/projects/odessa/files/Galleta";
+    maintainers = with maintainers; [ d3vil0p3r ];
+    platforms = platforms.unix;
+    license = licenses.bsd3;
+  };
+})
