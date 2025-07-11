From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ntfy-sh: modernize
Date: Fri, 11 Jul 2025 07:49:12 +0000
Message-ID: <424251.patch.9b2ae092be8f@nixpkgs.nixlore.dev>
In-Reply-To: <424251@nixpkgs.nixlore.dev>
References: <424251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424251/commits/9b2ae092be8fc8eebf58ac812bc24bbcd2da1c1e
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-sh/package.nix | 125 +++++++++++++++-------------
 1 file changed, 67 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 64bdf4261663..17a97a464f87 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -10,73 +10,82 @@
   python3Packages,
 }:
 
-buildGoModule rec {
-  pname = "ntfy-sh";
-  version = "2.13.0";
+buildGoModule (
+  finalAttrs:
 
-  src = fetchFromGitHub {
-    owner = "binwiederhier";
-    repo = "ntfy";
-    tag = "v${version}";
-    hash = "sha256-D4wLIGVItH5lZlfmgd2+QsqB4PHlyX4ORpwT1NGdV60=";
-  };
+  let
+    ui = buildNpmPackage {
+      inherit (finalAttrs) src version;
+      pname = "ntfy-sh-ui";
+      npmDepsHash = "sha256-oiOv4d+Gxk43gUAZXrTpcsfuEEpGyJMYS19ZRHf9oF8=";
 
-  vendorHash = "sha256-7+nvkyLcdQZ/B4Lly4ygcOGxSLkXXqCqu7xvCB4+8Wo=";
+      prePatch = ''
+        cd web/
+      '';
 
-  ui = buildNpmPackage {
-    inherit src version;
-    pname = "ntfy-sh-ui";
-    npmDepsHash = "sha256-oiOv4d+Gxk43gUAZXrTpcsfuEEpGyJMYS19ZRHf9oF8=";
+      installPhase = ''
+        runHook preInstall
 
-    prePatch = ''
-      cd web/
-    '';
+        mv build/index.html build/app.html
+        rm build/config.js
+        mkdir -p $out
+        mv build/ $out/site
 
-    installPhase = ''
-      mv build/index.html build/app.html
-      rm build/config.js
-      mkdir -p $out
-      mv build/ $out/site
-    '';
-  };
+        runHook postInstall
+      '';
+    };
+  in
+  {
+    pname = "ntfy-sh";
+    version = "2.13.0";
 
-  doCheck = false;
+    src = fetchFromGitHub {
+      owner = "binwiederhier";
+      repo = "ntfy";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-D4wLIGVItH5lZlfmgd2+QsqB4PHlyX4ORpwT1NGdV60=";
+    };
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
+    vendorHash = "sha256-7+nvkyLcdQZ/B4Lly4ygcOGxSLkXXqCqu7xvCB4+8Wo=";
 
-  nativeBuildInputs = [
-    debianutils
-    mkdocs
-    python3
-    python3Packages.mkdocs-material
-    python3Packages.mkdocs-minify-plugin
-  ];
+    doCheck = false;
 
-  postPatch = ''
-    sed -i 's# /bin/echo# echo#' Makefile
-  '';
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.version=${finalAttrs.version}"
+    ];
 
-  preBuild = ''
-    cp -r ${ui}/site/ server/
-    make docs-build
-  '';
+    nativeBuildInputs = [
+      debianutils
+      mkdocs
+      python3
+      python3Packages.mkdocs-material
+      python3Packages.mkdocs-minify-plugin
+    ];
 
-  passthru = {
-    updateScript = ./update.sh;
-    tests.ntfy-sh = nixosTests.ntfy-sh;
-  };
+    postPatch = ''
+      sed -i 's# /bin/echo# echo#' Makefile
+    '';
 
-  meta = with lib; {
-    description = "Send push notifications to your phone or desktop via PUT/POST";
-    homepage = "https://ntfy.sh";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      arjan-s
-      fpletz
-    ];
-  };
-}
+    preBuild = ''
+      cp -r ${ui}/site/ server/
+      make docs-build
+    '';
+
+    passthru = {
+      updateScript = ./update.sh;
+      tests.ntfy-sh = nixosTests.ntfy-sh;
+    };
+
+    meta = {
+      description = "Send push notifications to your phone or desktop via PUT/POST";
+      homepage = "https://ntfy.sh";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        arjan-s
+        fpletz
+      ];
+    };
+  }
+)
