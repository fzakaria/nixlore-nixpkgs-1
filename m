From: "paaradiso" <paaradiso@swag.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] format discord/linux.nix
Date: Thu, 20 Mar 2025 15:25:15 +0000
Message-ID: <391588.patch.bb03d287dcbf@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/bb03d287dcbf3c4109c2068b699a05ed17b97abc
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/linux.nix      | 289 +++++++++---------
 1 file changed, 147 insertions(+), 142 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 643301c40aab..2d15e7bd461a 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -67,167 +67,172 @@
   withTTS ? true,
   enableAutoscroll ? false,
 }:
-assert lib.assertMsg (!(withMoonlight && withVencord)) "discord: Moonlight and Vencord can not be enabled at the same time"; let
+assert lib.assertMsg (
+  !(withMoonlight && withVencord)
+) "discord: Moonlight and Vencord can not be enabled at the same time";
+let
   disableBreakingUpdates =
     runCommand "disable-breaking-updates.py"
-    {
-      pythonInterpreter = "${python3.interpreter}";
-      configDirName = lib.toLower binaryName;
-      meta.mainProgram = "disable-breaking-updates.py";
-    }
-    ''
-      mkdir -p $out/bin
-      cp ${./disable-breaking-updates.py} $out/bin/disable-breaking-updates.py
-      substituteAllInPlace $out/bin/disable-breaking-updates.py
-      chmod +x $out/bin/disable-breaking-updates.py
-    '';
+      {
+        pythonInterpreter = "${python3.interpreter}";
+        configDirName = lib.toLower binaryName;
+        meta.mainProgram = "disable-breaking-updates.py";
+      }
+      ''
+        mkdir -p $out/bin
+        cp ${./disable-breaking-updates.py} $out/bin/disable-breaking-updates.py
+        substituteAllInPlace $out/bin/disable-breaking-updates.py
+        chmod +x $out/bin/disable-breaking-updates.py
+      '';
 in
-  stdenv.mkDerivation rec {
-    inherit
-      pname
-      version
-      src
-      meta
-      ;
+stdenv.mkDerivation rec {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
 
-    nativeBuildInputs = [
+  nativeBuildInputs = [
+    alsa-lib
+    autoPatchelfHook
+    cups
+    libdrm
+    libuuid
+    libXdamage
+    libX11
+    libXScrnSaver
+    libXtst
+    libxcb
+    libxshmfence
+    libgbm
+    nss
+    wrapGAppsHook3
+    makeShellWrapper
+  ];
+
+  dontWrapGApps = true;
+
+  libPath = lib.makeLibraryPath (
+    [
+      libcxx
+      systemd
+      libpulseaudio
+      libdrm
+      libgbm
+      stdenv.cc.cc
       alsa-lib
-      autoPatchelfHook
+      atk
+      at-spi2-atk
+      at-spi2-core
+      cairo
       cups
-      libdrm
+      dbus
+      expat
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gtk3
+      libglvnd
+      libnotify
+      libX11
+      libXcomposite
+      libunity
       libuuid
+      libXcursor
       libXdamage
-      libX11
-      libXScrnSaver
+      libXext
+      libXfixes
+      libXi
+      libXrandr
+      libXrender
       libXtst
+      nspr
       libxcb
-      libxshmfence
-      libgbm
-      nss
-      wrapGAppsHook3
-      makeShellWrapper
-    ];
-
-    dontWrapGApps = true;
+      pango
+      pipewire
+      libXScrnSaver
+      libappindicator-gtk3
+      libdbusmenu
+      wayland
+    ]
+    ++ lib.optional withTTS speechd-minimal
+  );
 
-    libPath = lib.makeLibraryPath (
-      [
-        libcxx
-        systemd
-        libpulseaudio
-        libdrm
-        libgbm
-        stdenv.cc.cc
-        alsa-lib
-        atk
-        at-spi2-atk
-        at-spi2-core
-        cairo
-        cups
-        dbus
-        expat
-        fontconfig
-        freetype
-        gdk-pixbuf
-        glib
-        gtk3
-        libglvnd
-        libnotify
-        libX11
-        libXcomposite
-        libunity
-        libuuid
-        libXcursor
-        libXdamage
-        libXext
-        libXfixes
-        libXi
-        libXrandr
-        libXrender
-        libXtst
-        nspr
-        libxcb
-        pango
-        pipewire
-        libXScrnSaver
-        libappindicator-gtk3
-        libdbusmenu
-        wayland
-      ]
-      ++ lib.optional withTTS speechd-minimal
-    );
+  installPhase = ''
+    runHook preInstall
 
-    installPhase = ''
-      runHook preInstall
+    mkdir -p $out/{bin,opt/${binaryName},share/pixmaps,share/icons/hicolor/256x256/apps}
+    mv * $out/opt/${binaryName}
 
-      mkdir -p $out/{bin,opt/${binaryName},share/pixmaps,share/icons/hicolor/256x256/apps}
-      mv * $out/opt/${binaryName}
+    chmod +x $out/opt/${binaryName}/${binaryName}
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+        $out/opt/${binaryName}/${binaryName}
 
-      chmod +x $out/opt/${binaryName}/${binaryName}
-      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
-          $out/opt/${binaryName}/${binaryName}
+    wrapProgramShell $out/opt/${binaryName}/${binaryName} \
+        "''${gappsWrapperArgs[@]}" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        ${lib.strings.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
+        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName} \
+        --run "${lib.getExe disableBreakingUpdates}"
 
-      wrapProgramShell $out/opt/${binaryName}/${binaryName} \
-          "''${gappsWrapperArgs[@]}" \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-          ${lib.strings.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
-          --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-          --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName} \
-          --run "${lib.getExe disableBreakingUpdates}"
+    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
+    # Without || true the install would fail on case-insensitive filesystems
+    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
 
-      ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
-      # Without || true the install would fail on case-insensitive filesystems
-      ln -s $out/opt/${binaryName}/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
+    ln -s $out/opt/${binaryName}/discord.png $out/share/pixmaps/${pname}.png
+    ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
 
-      ln -s $out/opt/${binaryName}/discord.png $out/share/pixmaps/${pname}.png
-      ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
+    ln -s "$desktopItem/share/applications" $out/share/
 
-      ln -s "$desktopItem/share/applications" $out/share/
+    runHook postInstall
+  '';
 
-      runHook postInstall
+  postInstall =
+    lib.strings.optionalString withOpenASAR ''
+      cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
+    ''
+    + lib.strings.optionalString withVencord ''
+      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
+      mkdir $out/opt/${binaryName}/resources/app.asar
+      echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
+      echo 'require("${vencord}/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
+    ''
+    + lib.strings.optionalString withMoonlight ''
+      mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
+      mkdir $out/opt/${binaryName}/resources/app
+      echo '{"name":"discord","main":"injector.js","private": true}' > $out/opt/${binaryName}/resources/app/package.json
+      echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
     '';
 
-    postInstall =
-      lib.strings.optionalString withOpenASAR ''
-        cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
-      ''
-      + lib.strings.optionalString withVencord ''
-        mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
-        mkdir $out/opt/${binaryName}/resources/app.asar
-        echo '{"name":"discord","main":"index.js"}' > $out/opt/${binaryName}/resources/app.asar/package.json
-        echo 'require("${vencord}/patcher.js")' > $out/opt/${binaryName}/resources/app.asar/index.js
-      ''
-      + lib.strings.optionalString withMoonlight ''
-        mv $out/opt/${binaryName}/resources/app.asar $out/opt/${binaryName}/resources/_app.asar
-        mkdir $out/opt/${binaryName}/resources/app
-        echo '{"name":"discord","main":"injector.js","private": true}' > $out/opt/${binaryName}/resources/app/package.json
-        echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
-      '';
-
-    desktopItem = makeDesktopItem {
-      name = pname;
-      exec = binaryName + lib.strings.optionalString enableAutoscroll " --enable-blink-features=MiddleClickAutoscroll";
-      icon = pname;
-      inherit desktopName;
-      genericName = meta.description;
-      categories = [
-        "Network"
-        "InstantMessaging"
-      ];
-      mimeTypes = ["x-scheme-handler/discord"];
-      startupWMClass = "discord";
-    };
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec =
+      binaryName
+      + lib.strings.optionalString enableAutoscroll " --enable-blink-features=MiddleClickAutoscroll";
+    icon = pname;
+    inherit desktopName;
+    genericName = meta.description;
+    categories = [
+      "Network"
+      "InstantMessaging"
+    ];
+    mimeTypes = [ "x-scheme-handler/discord" ];
+    startupWMClass = "discord";
+  };
 
-    passthru = {
-      # make it possible to run disableBreakingUpdates standalone
-      inherit disableBreakingUpdates;
-      updateScript = writeScript "discord-update-script" ''
-        #!/usr/bin/env nix-shell
-        #!nix-shell -i bash -p curl gnugrep common-updater-scripts
-        set -eou pipefail;
-        url=$(curl -sI -o /dev/null -w '%header{location}' "https://discord.com/api/download/${branch}?platform=linux&format=tar.gz")
-        version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
-        update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
-      '';
-    };
-  }
+  passthru = {
+    # make it possible to run disableBreakingUpdates standalone
+    inherit disableBreakingUpdates;
+    updateScript = writeScript "discord-update-script" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl gnugrep common-updater-scripts
+      set -eou pipefail;
+      url=$(curl -sI -o /dev/null -w '%header{location}' "https://discord.com/api/download/${branch}?platform=linux&format=tar.gz")
+      version=$(echo $url | grep -oP '/\K(\d+\.){2}\d+')
+      update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
+    '';
+  };
+}
