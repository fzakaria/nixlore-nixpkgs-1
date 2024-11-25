From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] dotnet: run postFixup based on hostPlatform
Date: Mon, 25 Nov 2024 16:15:04 +0000
Message-ID: <359035.patch.a806e40c867f@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/a806e40c867f41e173fb915743e217df0479111a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 003135da3224fc76cff37045891ef4b05712741d)
---
 .../compilers/dotnet/build-dotnet.nix         | 260 +++++++++---------
 1 file changed, 131 insertions(+), 129 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 7ff441c39162..68218f71bd42 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -91,136 +91,138 @@ let
   );
 
 in
-mkWrapper type (stdenv.mkDerivation rec {
-  inherit pname version;
-
-  # Some of these dependencies are `dlopen()`ed.
-  nativeBuildInputs =
-    [
-      makeWrapper
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
-    ++ lib.optionals (type == "sdk" && stdenv.hostPlatform.isDarwin) [
+mkWrapper type (
+  stdenv.mkDerivation rec {
+    inherit pname version;
+
+    # Some of these dependencies are `dlopen()`ed.
+    nativeBuildInputs =
+      [
+        makeWrapper
+      ]
+      ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+      ++ lib.optionals (type == "sdk" && stdenv.hostPlatform.isDarwin) [
+        xmlstarlet
+        sigtool
+      ];
+
+    buildInputs = [
+      stdenv.cc.cc
+      zlib
+      icu
+      libkrb5
+      curl
       xmlstarlet
-      sigtool
-    ];
-
-  buildInputs = [
-    stdenv.cc.cc
-    zlib
-    icu
-    libkrb5
-    curl
-    xmlstarlet
-  ] ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12;
-
-  src = fetchurl (
-    srcs.${hostRid} or (throw "Missing source (url and hash) for host RID: ${hostRid}")
-  );
-
-  sourceRoot = ".";
-
-  postPatch =
-    if type == "sdk" then
-      (
-        ''
-          xmlstarlet ed \
-            --inplace \
-            -s //_:Project -t elem -n Import \
-            -i \$prev -t attr -n Project -v "${extraTargets}" \
-            sdk/*/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets
-        ''
-        + lib.optionalString stdenv.hostPlatform.isDarwin ''
-          codesign --remove-signature packs/Microsoft.NETCore.App.Host.osx-*/*/runtimes/osx-*/native/{apphost,singlefilehost}
-        ''
-      )
-    else
-      null;
-
-  dontPatchELF = true;
-  noDumpEnvVars = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/doc/$pname/$version
-    mv LICENSE.txt $out/share/doc/$pname/$version/
-    mv ThirdPartyNotices.txt $out/share/doc/$pname/$version/
-
-    mkdir -p $out/share/dotnet
-    cp -r ./ $out/share/dotnet
-
-    mkdir -p $out/bin
-    ln -s $out/share/dotnet/dotnet $out/bin/dotnet
-
-    runHook postInstall
-  '';
-
-  # Tell autoPatchelf about runtime dependencies.
-  # (postFixup phase is run before autoPatchelfHook.)
-  postFixup = lib.optionalString stdenv.targetPlatform.isLinux ''
-    patchelf \
-      --add-needed libicui18n.so \
-      --add-needed libicuuc.so \
-      $out/share/dotnet/shared/Microsoft.NETCore.App/*/libcoreclr.so \
-      $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Globalization.Native.so \
-      $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
-    patchelf \
-      --add-needed libgssapi_krb5.so \
-      $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Net.Security.Native.so \
-      $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
-    patchelf \
-      --add-needed libssl.so \
-      $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Security.Cryptography.Native.OpenSsl.so \
-      $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
-  '';
-
-  # fixes: Could not load ICU data. UErrorCode: 2
-  propagatedSandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    (allow file-read* (subpath "/usr/share/icu"))
-    (allow file-read* (subpath "/private/var/db/mds/system"))
-    (allow mach-lookup (global-name "com.apple.SecurityServer")
-                       (global-name "com.apple.system.opendirectoryd.membership"))
-  '';
-
-  passthru =
-    {
-      inherit icu hasILCompiler;
-    }
-    // lib.optionalAttrs (type == "sdk") {
-      packages = commonPackages ++ hostPackages.${hostRid} ++ targetPackages.${targetRid};
-      inherit targetPackages;
-
-      updateScript =
+    ] ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12;
+
+    src = fetchurl (
+      srcs.${hostRid} or (throw "Missing source (url and hash) for host RID: ${hostRid}")
+    );
+
+    sourceRoot = ".";
+
+    postPatch =
+      if type == "sdk" then
+        (
+          ''
+            xmlstarlet ed \
+              --inplace \
+              -s //_:Project -t elem -n Import \
+              -i \$prev -t attr -n Project -v "${extraTargets}" \
+              sdk/*/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets
+          ''
+          + lib.optionalString stdenv.hostPlatform.isDarwin ''
+            codesign --remove-signature packs/Microsoft.NETCore.App.Host.osx-*/*/runtimes/osx-*/native/{apphost,singlefilehost}
+          ''
+        )
+      else
+        null;
+
+    dontPatchELF = true;
+    noDumpEnvVars = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share/doc/$pname/$version
+      mv LICENSE.txt $out/share/doc/$pname/$version/
+      mv ThirdPartyNotices.txt $out/share/doc/$pname/$version/
+
+      mkdir -p $out/share/dotnet
+      cp -r ./ $out/share/dotnet
+
+      mkdir -p $out/bin
+      ln -s $out/share/dotnet/dotnet $out/bin/dotnet
+
+      runHook postInstall
+    '';
+
+    # Tell autoPatchelf about runtime dependencies.
+    # (postFixup phase is run before autoPatchelfHook.)
+    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf \
+        --add-needed libicui18n.so \
+        --add-needed libicuuc.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/libcoreclr.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Globalization.Native.so \
+        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
+      patchelf \
+        --add-needed libgssapi_krb5.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Net.Security.Native.so \
+        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
+      patchelf \
+        --add-needed libssl.so \
+        $out/share/dotnet/shared/Microsoft.NETCore.App/*/*System.Security.Cryptography.Native.OpenSsl.so \
+        $out/share/dotnet/packs/Microsoft.NETCore.App.Host.${hostRid}/*/runtimes/${hostRid}/native/*host
+    '';
+
+    # fixes: Could not load ICU data. UErrorCode: 2
+    propagatedSandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      (allow file-read* (subpath "/usr/share/icu"))
+      (allow file-read* (subpath "/private/var/db/mds/system"))
+      (allow mach-lookup (global-name "com.apple.SecurityServer")
+                         (global-name "com.apple.system.opendirectoryd.membership"))
+    '';
+
+    passthru =
+      {
+        inherit icu hasILCompiler;
+      }
+      // lib.optionalAttrs (type == "sdk") {
+        packages = commonPackages ++ hostPackages.${hostRid} ++ targetPackages.${targetRid};
+        inherit targetPackages;
+
+        updateScript =
+          let
+            majorVersion = lib.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
+          in
+          [
+            ./update.sh
+            majorVersion
+          ];
+      };
+
+    meta = with lib; {
+      description = builtins.getAttr type descriptions;
+      homepage = "https://dotnet.github.io/";
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        kuznero
+        mdarocha
+        corngood
+      ];
+      mainProgram = "dotnet";
+      platforms = lib.filter (
+        platform:
         let
-          majorVersion = lib.concatStringsSep "." (lib.take 2 (lib.splitVersion version));
+          e = builtins.tryEval (systemToDotnetRid platform);
         in
-        [
-          ./update.sh
-          majorVersion
-        ];
+        e.success && srcs ? "${e.value}"
+      ) lib.platforms.all;
+      sourceProvenance = with lib.sourceTypes; [
+        binaryBytecode
+        binaryNativeCode
+      ];
     };
-
-  meta = with lib; {
-    description = builtins.getAttr type descriptions;
-    homepage = "https://dotnet.github.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      kuznero
-      mdarocha
-      corngood
-    ];
-    mainProgram = "dotnet";
-    platforms = lib.filter (
-      platform:
-      let
-        e = builtins.tryEval (systemToDotnetRid platform);
-      in
-      e.success && srcs ? "${e.value}"
-    ) lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-  };
-})
+  }
+)
