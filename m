From: "Colton Donnelly" <colton@donn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: add aarch64-darwin target
Date: Sat, 18 Nov 2023 07:42:11 +0000
Message-ID: <268249.patch.ed5f900224a8@nixpkgs.nixlore.dev>
In-Reply-To: <268249@nixpkgs.nixlore.dev>
References: <268249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268249/commits/ed5f900224a8ee1c1f7456e55f4f4eea28a6f252
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 114 ++++++++++++++--------
 1 file changed, 72 insertions(+), 42 deletions(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index a40064bb5ff8..b4a3d72023ea 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -7,62 +7,87 @@
 , electron_25
 , git
 , nix-update-script
+, undmg
+, unzip
 }:
 
 stdenv.mkDerivation (finalAttrs: let
   inherit (finalAttrs) pname version src appimageContents;
 
-in {
-  pname = "logseq";
-  version = "0.9.20";
+  appname = "Logseq";
 
-  src = fetchurl {
-    url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
-    hash = "sha256-iT0Gc/ePx1tUNTPoE2Ol+dHUmbS4CkneZbyraRBx5Ak=";
-    name = "${pname}-${version}.AppImage";
-  };
+  linux = {
+    src = fetchurl {
+      url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
+      hash = "sha256-iT0Gc/ePx1tUNTPoE2Ol+dHUmbS4CkneZbyraRBx5Ak=";
+      name = "${pname}-${version}.AppImage";
+    };
 
-  appimageContents = appimageTools.extract {
-    inherit pname src version;
-  };
+    appimageContents = appimageTools.extract {
+      inherit pname src version;
+    };
 
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
+    dontUnpack = true;
+    dontConfigure = true;
+    dontBuild = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+    nativeBuildInputs = [ makeWrapper ];
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    mkdir -p $out/bin $out/share/${pname} $out/share/applications
-    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
-    cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
+      mkdir -p $out/bin $out/share/${pname} $out/share/applications
+      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
+      cp -a ${appimageContents}/${appname}.desktop $out/share/applications/${pname}.desktop
 
-    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
-    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
-    chmod +w $out/share/${pname}/resources/app/node_modules/dugite
-    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
-    chmod -w $out/share/${pname}/resources/app/node_modules/dugite
+      # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
+      chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
+      chmod +w $out/share/${pname}/resources/app/node_modules/dugite
+      rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
+      chmod -w $out/share/${pname}/resources/app/node_modules/dugite
 
-    mkdir -p $out/share/pixmaps
-    ln -s $out/share/${pname}/resources/app/icons/logseq.png $out/share/pixmaps/${pname}.png
+      mkdir -p $out/share/pixmaps
+      ln -s $out/share/${pname}/resources/app/icons/logseq.png $out/share/pixmaps/${pname}.png
 
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace Exec=Logseq Exec=${pname} \
-      --replace Icon=Logseq Icon=${pname}
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace Exec=${appname} Exec=${pname} \
+        --replace Icon=${appname} Icon=${pname}
+
+      runHook postInstall
+    '';
+
+    postFixup = ''
+      # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
+      makeWrapper ${electron_25}/bin/electron $out/bin/${pname} \
+        --set "LOCAL_GIT_DIRECTORY" ${git} \
+        --add-flags $out/share/${pname}/resources/app \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
+    '';
+  };
 
-    runHook postInstall
-  '';
+  darwin = {
+    src = fetchurl {
+      url =  "https://github.com/logseq/logseq/releases/download/${version}/logseq-darwin-arm64-${version}.dmg";
+      hash = "sha256-h5I1ZSIdo7yGfhryJSyvQFSo0OIPfcFxfDoSIaI48IM=";
+      name = "${pname}-${version}.dmg";
+    };
 
-  postFixup = ''
-    # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
-    makeWrapper ${electron_25}/bin/electron $out/bin/${pname} \
-      --set "LOCAL_GIT_DIRECTORY" ${git} \
-      --add-flags $out/share/${pname}/resources/app \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
-  '';
+    nativeBuildInputs = [ makeWrapper undmg unzip ];
+
+    installPhase = ''
+      runHook preinstall
+
+      mkdir -p $out/{bin,Applications/${appname}.app}
+      cp -R . $out/Applications/${appname}.app
+      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/${pname}
+
+      runHook postInstall
+    '';
+  };
+in (if stdenv.isLinux then linux else darwin) // {
+  pname = "logseq";
+  version = "0.9.20";
 
   passthru.updateScript = nix-update-script { };
 
@@ -71,7 +96,12 @@ in {
     homepage = "https://github.com/logseq/logseq";
     changelog = "https://github.com/logseq/logseq/releases/tag/${version}";
     license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [
+      cdmistman
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-linux"
+    ];
   };
 })
