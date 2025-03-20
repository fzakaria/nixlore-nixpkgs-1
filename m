From: "paaradiso" <paaradiso@swag.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] discord: add option to enable autoscrolling
Date: Thu, 20 Mar 2025 15:25:14 +0000
Message-ID: <391588.patch.7d7230565585@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/7d723056558548794ef4d6912887c07d82c10022
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/linux.nix      | 309 +++++++++---------
 1 file changed, 152 insertions(+), 157 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index d0d8a85bc199..643301c40aab 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -65,174 +65,169 @@
   withMoonlight ? false,
   moonlight,
   withTTS ? true,
+  enableAutoscroll ? false,
 }:
-
-assert lib.assertMsg (
-  !(withMoonlight && withVencord)
-) "discord: Moonlight and Vencord can not be enabled at the same time";
-
-let
+assert lib.assertMsg (!(withMoonlight && withVencord)) "discord: Moonlight and Vencord can not be enabled at the same time"; let
   disableBreakingUpdates =
     runCommand "disable-breaking-updates.py"
-      {
-        pythonInterpreter = "${python3.interpreter}";
-        configDirName = lib.toLower binaryName;
-        meta.mainProgram = "disable-breaking-updates.py";
-      }
-      ''
-        mkdir -p $out/bin
-        cp ${./disable-breaking-updates.py} $out/bin/disable-breaking-updates.py
-        substituteAllInPlace $out/bin/disable-breaking-updates.py
-        chmod +x $out/bin/disable-breaking-updates.py
-      '';
+    {
+      pythonInterpreter = "${python3.interpreter}";
+      configDirName = lib.toLower binaryName;
+      meta.mainProgram = "disable-breaking-updates.py";
+    }
+    ''
+      mkdir -p $out/bin
+      cp ${./disable-breaking-updates.py} $out/bin/disable-breaking-updates.py
+      substituteAllInPlace $out/bin/disable-breaking-updates.py
+      chmod +x $out/bin/disable-breaking-updates.py
+    '';
 in
-
-stdenv.mkDerivation rec {
-  inherit
-    pname
-    version
-    src
-    meta
-    ;
-
-  nativeBuildInputs = [
-    alsa-lib
-    autoPatchelfHook
-    cups
-    libdrm
-    libuuid
-    libXdamage
-    libX11
-    libXScrnSaver
-    libXtst
-    libxcb
-    libxshmfence
-    libgbm
-    nss
-    wrapGAppsHook3
-    makeShellWrapper
-  ];
-
-  dontWrapGApps = true;
-
-  libPath = lib.makeLibraryPath (
-    [
-      libcxx
-      systemd
-      libpulseaudio
-      libdrm
-      libgbm
-      stdenv.cc.cc
+  stdenv.mkDerivation rec {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    nativeBuildInputs = [
       alsa-lib
-      atk
-      at-spi2-atk
-      at-spi2-core
-      cairo
+      autoPatchelfHook
       cups
-      dbus
-      expat
-      fontconfig
-      freetype
-      gdk-pixbuf
-      glib
-      gtk3
-      libglvnd
-      libnotify
-      libX11
-      libXcomposite
-      libunity
+      libdrm
       libuuid
-      libXcursor
       libXdamage
-      libXext
-      libXfixes
-      libXi
-      libXrandr
-      libXrender
+      libX11
+      libXScrnSaver
       libXtst
-      nspr
       libxcb
-      pango
-      pipewire
-      libXScrnSaver
-      libappindicator-gtk3
-      libdbusmenu
-      wayland
-    ]
-    ++ lib.optional withTTS speechd-minimal
-  );
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,opt/${binaryName},share/pixmaps,share/icons/hicolor/256x256/apps}
-    mv * $out/opt/${binaryName}
-
-    chmod +x $out/opt/${binaryName}/${binaryName}
-    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
-        $out/opt/${binaryName}/${binaryName}
-
-    wrapProgramShell $out/opt/${binaryName}/${binaryName} \
-        "''${gappsWrapperArgs[@]}" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-        ${lib.strings.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
-        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName} \
-        --run "${lib.getExe disableBreakingUpdates}"
-
-    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
-    # Without || true the install would fail on case-insensitive filesystems
-    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
-
-    ln -s $out/opt/${binaryName}/discord.png $out/share/pixmaps/${pname}.png
-    ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
-
-    ln -s "$desktopItem/share/applications" $out/share/
-
-    runHook postInstall
-  '';
+      libxshmfence
+      libgbm
+      nss
+      wrapGAppsHook3
+      makeShellWrapper
+    ];
 
-  postInstall =
-    lib.strings.optionalString withOpenASAR ''
-      cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
-    ''
-    + lib.strings.optionalString withVencord ''
-      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
-      mkdir $out/opt/${binaryName}/resources/app.asar
-      echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
-      echo 'require("${vencord}/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
-    ''
-    + lib.strings.optionalString withMoonlight ''
-      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
-      mkdir $out/opt/${binaryName}/resources/app
-      echo '{"name":"discord","main":"injector.js","private": true}' > $out/opt/${binaryName}/resources/app/package.json
-      echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
+    dontWrapGApps = true;
+
+    libPath = lib.makeLibraryPath (
+      [
+        libcxx
+        systemd
+        libpulseaudio
+        libdrm
+        libgbm
+        stdenv.cc.cc
+        alsa-lib
+        atk
+        at-spi2-atk
+        at-spi2-core
+        cairo
+        cups
+        dbus
+        expat
+        fontconfig
+        freetype
+        gdk-pixbuf
+        glib
+        gtk3
+        libglvnd
+        libnotify
+        libX11
+        libXcomposite
+        libunity
+        libuuid
+        libXcursor
+        libXdamage
+        libXext
+        libXfixes
+        libXi
+        libXrandr
+        libXrender
+        libXtst
+        nspr
+        libxcb
+        pango
+        pipewire
+        libXScrnSaver
+        libappindicator-gtk3
+        libdbusmenu
+        wayland
+      ]
+      ++ lib.optional withTTS speechd-minimal
+    );
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{bin,opt/${binaryName},share/pixmaps,share/icons/hicolor/256x256/apps}
+      mv * $out/opt/${binaryName}
+
+      chmod +x $out/opt/${binaryName}/${binaryName}
+      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+          $out/opt/${binaryName}/${binaryName}
+
+      wrapProgramShell $out/opt/${binaryName}/${binaryName} \
+          "''${gappsWrapperArgs[@]}" \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+          ${lib.strings.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
+          --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+          --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName} \
+          --run "${lib.getExe disableBreakingUpdates}"
+
+      ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
+      # Without || true the install would fail on case-insensitive filesystems
+      ln -s $out/opt/${binaryName}/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
+
+      ln -s $out/opt/${binaryName}/discord.png $out/share/pixmaps/${pname}.png
+      ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
+
+      ln -s "$desktopItem/share/applications" $out/share/
+
+      runHook postInstall
     '';
 
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = binaryName;
-    icon = pname;
-    inherit desktopName;
-    genericName = meta.description;
-    categories = [
-      "Network"
-      "InstantMessaging"
-    ];
-    mimeTypes = [ "x-scheme-handler/discord" ];
-    startupWMClass = "discord";
-  };
+    postInstall =
+      lib.strings.optionalString withOpenASAR ''
+        cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
+      ''
+      + lib.strings.optionalString withVencord ''
+        mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
+        mkdir $out/opt/${binaryName}/resources/app.asar
+        echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
+        echo 'require("${vencord}/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
+      ''
+      + lib.strings.optionalString withMoonlight ''
+        mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
+        mkdir $out/opt/${binaryName}/resources/app
+        echo '{"name":"discord","main":"injector.js","private": true}' > $out/opt/${binaryName}/resources/app/package.json
+        echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
+      '';
 
-  passthru = {
-    # make it possible to run disableBreakingUpdates standalone
-    inherit disableBreakingUpdates;
-    updateScript = writeScript "discord-update-script" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl gnugrep common-updater-scripts
-      set -eou pipefail;
-      url=$(curl -sI -o /dev/null -w '%header{location}' "https://discord.com/api/download/${branch}?platform=linux&format=tar.gz")
-      version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
-      update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
-    '';
-  };
-}
+    desktopItem = makeDesktopItem {
+      name = pname;
+      exec = binaryName + lib.strings.optionalString enableAutoscroll " --enable-blink-features=MiddleClickAutoscroll";
+      icon = pname;
+      inherit desktopName;
+      genericName = meta.description;
+      categories = [
+        "Network"
+        "InstantMessaging"
+      ];
+      mimeTypes = ["x-scheme-handler/discord"];
+      startupWMClass = "discord";
+    };
+
+    passthru = {
+      # make it possible to run disableBreakingUpdates standalone
+      inherit disableBreakingUpdates;
+      updateScript = writeScript "discord-update-script" ''
+        #!/usr/bin/env nix-shell
+        #!nix-shell -i bash -p curl gnugrep common-updater-scripts
+        set -eou pipefail;
+        url=$(curl -sI -o /dev/null -w '%header{location}' "https://discord.com/api/download/${branch}?platform=linux&format=tar.gz")
+        version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
+        update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
+      '';
+    };
+  }
