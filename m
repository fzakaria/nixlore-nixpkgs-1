From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apptainer, singularity: reuse $stdenv/setup phases
Date: Mon, 25 Mar 2024 04:36:16 +0000
Message-ID: <298838.patch.71353abfd5d9@nixpkgs.nixlore.dev>
In-Reply-To: <298838@nixpkgs.nixlore.dev>
References: <298838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298838/commits/71353abfd5d955eb5187085f4ab248bc572a3688
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/generic.nix    | 34 +++++++++----------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index a4d4e5f2271d..30c360be6727 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -153,6 +153,9 @@ in
   configureScript = "./mconfig";
 
   configureFlags = [
+    "-V"
+    version
+
     "--localstatedir=${
       if externalLocalStateDir != null then externalLocalStateDir else "${placeholder "out"}/var/lib"
     }"
@@ -205,29 +208,24 @@ in
     '') sourceFilesWithDefaultPaths}
   '';
 
+  # Run configure script with `$stdenv/setup`-provided scriptConfigure function
   postConfigure = ''
-    # Code borrowed from pkgs/stdenv/generic/setup.sh configurePhase()
-
-    # set to empty if unset
-    : ''${configureFlags=}
+    scriptConfigure
+  '';
 
-    # shellcheck disable=SC2086
-    $configureScript -V ${version} "''${prefixKey:---prefix=}$prefix" $configureFlags "''${configureFlagsArray[@]}"
+  makeFlags = [
+    "-Cbuilddir"
+  ];
 
-    # End of the code from pkgs/stdenv/generic/setup.sh configurPhase()
-  '';
+  # Use `$stdenv/setup`'s buildPhase
+  buildPhase = "";
 
-  buildPhase = ''
-    runHook preBuild
-    make -C builddir -j"$NIX_BUILD_CORES"
-    runHook postBuild
-  '';
+  installFlags = [
+    "LOCALSTATEDIR=${placeholder "out"}/var/lib"
+  ];
 
-  installPhase = ''
-    runHook preInstall
-    make -C builddir install LOCALSTATEDIR="$out/var/lib"
-    runHook postInstall
-  '';
+  # Use `$stdenv/setup`'s installPhase
+  installPhase = "";
 
   postFixup = ''
     substituteInPlace "$out/bin/run-singularity" \
