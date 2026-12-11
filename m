From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-phoenix{,-canary,-development,-ptb,-stable}: init at 2.0.101321
Date: Fri, 11 Dec 2026 11:40:47 +0000
Message-ID: <600743.patch.d121d06e335b@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743/commits/d121d06e335b2a3dc3f88f26687da931616754ac
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/discord-phoenix-canary/package.nix     |  12 +
 .../discord-phoenix-development/package.nix   |  12 +
 .../di/discord-phoenix-ptb/package.nix        |  12 +
 .../di/discord-phoenix-stable/package.nix     |  12 +
 pkgs/by-name/di/discord-phoenix/darwin.nix    |  60 +++++
 pkgs/by-name/di/discord-phoenix/linux.nix     | 205 ++++++++++++++++++
 pkgs/by-name/di/discord-phoenix/package.nix   |  74 +++++++
 pkgs/by-name/di/discord-phoenix/sources.json  |  55 +++++
 pkgs/by-name/di/discord-phoenix/update.sh     |  71 ++++++
 9 files changed, 513 insertions(+)
 create mode 100644 pkgs/by-name/di/discord-phoenix-canary/package.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix-development/package.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix-ptb/package.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix-stable/package.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix/darwin.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix/linux.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix/package.nix
 create mode 100644 pkgs/by-name/di/discord-phoenix/sources.json
 create mode 100755 pkgs/by-name/di/discord-phoenix/update.sh

diff --git a/pkgs/by-name/di/discord-phoenix-canary/package.nix b/pkgs/by-name/di/discord-phoenix-canary/package.nix
new file mode 100644
index 000000000000..024cf268e103
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix-canary/package.nix
@@ -0,0 +1,12 @@
+{
+  discord-phoenix,
+  ...
+}@args:
+
+discord-phoenix.override (
+  {
+    pname = "discord-phoenix-canary";
+    channel = "canary";
+  }
+  // removeAttrs args [ "discord-phoenix" ]
+)
diff --git a/pkgs/by-name/di/discord-phoenix-development/package.nix b/pkgs/by-name/di/discord-phoenix-development/package.nix
new file mode 100644
index 000000000000..c4402b3013ab
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix-development/package.nix
@@ -0,0 +1,12 @@
+{
+  discord-phoenix,
+  ...
+}@args:
+
+discord-phoenix.override (
+  {
+    pname = "discord-phoenix-development";
+    channel = "development";
+  }
+  // removeAttrs args [ "discord-phoenix" ]
+)
diff --git a/pkgs/by-name/di/discord-phoenix-ptb/package.nix b/pkgs/by-name/di/discord-phoenix-ptb/package.nix
new file mode 100644
index 000000000000..0a12cb8eff04
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix-ptb/package.nix
@@ -0,0 +1,12 @@
+{
+  discord-phoenix,
+  ...
+}@args:
+
+discord-phoenix.override (
+  {
+    pname = "discord-phoenix-ptb";
+    channel = "ptb";
+  }
+  // removeAttrs args [ "discord-phoenix" ]
+)
diff --git a/pkgs/by-name/di/discord-phoenix-stable/package.nix b/pkgs/by-name/di/discord-phoenix-stable/package.nix
new file mode 100644
index 000000000000..3a9471174165
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix-stable/package.nix
@@ -0,0 +1,12 @@
+{
+  discord-phoenix,
+  ...
+}@args:
+
+discord-phoenix.override (
+  {
+    pname = "discord-phoenix-stable";
+    channel = "stable";
+  }
+  // removeAttrs args [ "discord-phoenix" ]
+)
diff --git a/pkgs/by-name/di/discord-phoenix/darwin.nix b/pkgs/by-name/di/discord-phoenix/darwin.nix
new file mode 100644
index 000000000000..f79d5f3b3360
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/darwin.nix
@@ -0,0 +1,60 @@
+{
+  stdenvNoCC,
+  brotli,
+  makeBinaryWrapper,
+  python3,
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+  desktopName,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    passthru
+    ;
+  meta = meta // {
+    mainDarwinApp = "${desktopName}.app";
+  };
+  strictDeps = true;
+  nativeBuildInputs = [
+    brotli
+    makeBinaryWrapper
+    python3
+  ];
+  dontUnpack = true;
+  # Preserve the signatures on the application and its bundled frameworks
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    app="$out/Applications/${desktopName}.app"
+    mkdir -p "$app" "$out/bin"
+    brotli -dc "$src" | tar -xf - -C "$app" --strip-components=2 --wildcards 'files/*.app/*'
+
+    # Direct launches need the executable and environment used by Launch Services
+    executable=$(python3 - "$app/Contents/Info.plist" <<'PY'
+    import plistlib
+    import sys
+
+    with open(sys.argv[1], "rb") as f:
+        info = plistlib.load(f)
+    print(info["CFBundleExecutable"])
+    with open("wrapper-args", "wb") as f:
+        for key, value in info.get("LSEnvironment", {}).items():
+            f.write(b"--set-default\0" + key.encode() + b"\0" + value.encode() + b"\0")
+    PY
+    )
+    test -x "$app/Contents/MacOS/$executable"
+    mapfile -d "" -t args < wrapper-args
+    makeBinaryWrapper "$app/Contents/MacOS/$executable" "$out/bin/${pname}" "''${args[@]}"
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/di/discord-phoenix/linux.nix b/pkgs/by-name/di/discord-phoenix/linux.nix
new file mode 100644
index 000000000000..171283f60194
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/linux.nix
@@ -0,0 +1,205 @@
+{
+  lib,
+  stdenv,
+  pkgs,
+  buildFHSEnv,
+  brotli,
+  autoPatchelfHook,
+  addDriverRunpath,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  makeShellWrapper,
+  mesa,
+  runCommand,
+  pname,
+  version,
+  src,
+  passthru,
+  meta,
+  desktopName,
+  launcher,
+  useFHSEnv,
+}:
+
+let
+  inherit (stdenv.hostPlatform) isAarch64;
+  installPayload = ''
+    mkdir -p "$app"
+    brotli -dc "$src" | tar -xf - --strip-components=1 -C "$app" files
+  '';
+  payload =
+    runCommand "discord-phoenix-payload-${version}"
+      {
+        inherit src;
+        meta = { inherit (meta) license platforms sourceProvenance; };
+        nativeBuildInputs = [ brotli ];
+      }
+      ''
+        app="$out"
+        ${installPayload}
+        test -x "$app/${launcher}"
+      '';
+  appId = "com.discord.libdiscord";
+  desktopItem = makeDesktopItem {
+    name = if pname == "discord-phoenix" then appId else pname;
+    inherit desktopName;
+    genericName = "Instant Messenger";
+    exec = "${pname} %u";
+    icon = if isAarch64 then appId else "internet-chat";
+    mimeTypes = [ "x-scheme-handler/discord" ];
+    startupWMClass = appId;
+    categories = [
+      "Network"
+      "InstantMessaging"
+    ];
+  };
+  installDesktop = ''
+    mkdir -p "$out/share"
+    ln -s ${desktopItem}/share/applications "$out/share/applications"
+    ${
+      if pname == "discord-phoenix" then
+        ''
+          ln -s "$app/share/doc" "$out/share/doc"
+        ''
+      else
+        ''
+          mkdir -p "$out/share/doc"
+          ln -s "$app/share/doc" "$out/share/doc/${pname}"
+        ''
+    }
+    ${lib.optionalString isAarch64 ''
+      ln -s "$app/share/icons" "$out/share/icons"
+    ''}
+  '';
+  runtimeFor =
+    p: with p; {
+      linked = [
+        alsa-lib
+        at-spi2-core
+        cairo
+        cups.lib
+        dbus.lib
+        expat
+        glib
+        libgbm
+        libpulseaudio
+        libx11
+        libxcb
+        libxcomposite
+        libxdamage
+        libxext
+        libxfixes
+        libxkbcommon
+        libxrandr
+        nspr
+        nss
+        pango
+        systemdLibs
+      ];
+      # Loaded at runtime by the host, media process and CEF helpers
+      dlopen = [
+        curl.out
+        fontconfig
+        gdk-pixbuf
+        gst_all_1.gstreamer
+        gtk3
+        krb5.lib
+        libglvnd
+        libva
+        libxcursor
+        pciutils
+        pipewire
+        speechd-minimal
+        vulkan-loader
+        wayland
+      ];
+      gstPlugins = with gst_all_1; [
+        gst-libav
+        gst-plugins-bad
+        gst-plugins-base
+        gst-plugins-good
+      ];
+      tools = [
+        pciutils
+        xdg-utils
+        zenity
+      ];
+    };
+  common = {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+  };
+in
+if useFHSEnv then
+  buildFHSEnv (
+    common
+    // {
+      runScript = "${payload}/${launcher}";
+      targetPkgs =
+        p:
+        let
+          runtime = runtimeFor p;
+        in
+        runtime.linked ++ runtime.dlopen ++ runtime.gstPlugins ++ runtime.tools ++ [ p.mesa ];
+      extraInstallCommands = ''
+        app=${payload}
+        ${installDesktop}
+      '';
+    }
+  )
+else
+  let
+    runtime = runtimeFor pkgs;
+  in
+  stdenv.mkDerivation (
+    common
+    // {
+      inherit src;
+      strictDeps = true;
+      dontUnpack = true;
+      dontStrip = true;
+      dontWrapGApps = true;
+      nativeBuildInputs = [
+        autoPatchelfHook
+        brotli
+        makeShellWrapper
+        wrapGAppsHook3
+      ];
+      buildInputs = runtime.linked ++ runtime.dlopen ++ runtime.gstPlugins ++ [ stdenv.cc.cc.lib ];
+      autoPatchelfFlags = [ "--preserve-origin" ];
+      appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") runtime.dlopen ++ [
+        "${addDriverRunpath.driverLink}/lib"
+      ];
+      installPhase = ''
+        runHook preInstall
+        app="$out/opt/${pname}"
+        ${installPayload}
+        # The sandboxed helper loads OpenH264 from a memfd without a runpath
+        find "$app" -type f -name discord-openh264-helper \
+          -exec patchelf --add-needed libstdc++.so.6 {} \;
+        ${installDesktop}
+        runHook postInstall
+      '';
+      preFixup = ''
+        app="$out/opt/${pname}"
+        host="$app/bin/discord-phoenix"
+        # Older payloads name the native host after the channel launcher
+        if [[ ! -x $host ]]; then
+          host="$app/bin/${launcher}"
+        fi
+        test -x "$host"
+        mkdir -p "$out/bin"
+        # Outside NixOS, host Vulkan drivers may depend on non-store libraries
+        makeShellWrapper "$host" "$out/bin/${pname}" \
+          --run 'if [[ ! -d ${addDriverRunpath.driverLink}/share/vulkan/icd.d && -z $VK_ADD_DRIVER_FILES ]]; then
+            export VK_ADD_DRIVER_FILES=${mesa}/share/vulkan/icd.d
+          fi' \
+          "''${gappsWrapperArgs[@]}" \
+          --suffix PATH : ${lib.makeBinPath runtime.tools}
+      '';
+    }
+  )
diff --git a/pkgs/by-name/di/discord-phoenix/package.nix b/pkgs/by-name/di/discord-phoenix/package.nix
new file mode 100644
index 000000000000..d2aaf26d5f3b
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+  fetchurl,
+  pname ? "discord-phoenix",
+  channel ? null,
+  useFHSEnv ? true,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+  inherit (stdenvNoCC.hostPlatform) system;
+  channels =
+    if channel == null then
+      [
+        "stable"
+        "development"
+      ]
+    else
+      [ channel ];
+  channelSources = release: sources.${release} or { };
+  selectedChannel = lib.findFirst (
+    release: (channelSources release) ? ${system}
+  ) (builtins.head channels) channels;
+  source =
+    (channelSources selectedChannel).${system}
+      or (throw "discord-phoenix: no ${selectedChannel} build for ${system}");
+  channelName = if selectedChannel == "ptb" then "PTB" else lib.toSentenceCase selectedChannel;
+  desktopName =
+    if pname == "discord-phoenix" then "Discord Phoenix" else "Discord Phoenix ${channelName}";
+  mkLinux =
+    useFHSEnv:
+    callPackage ./linux.nix (
+      platformArgs
+      // {
+        inherit useFHSEnv;
+        launcher = "Discord${lib.optionalString (selectedChannel != "stable") channelName}";
+      }
+    );
+  platformArgs = {
+    inherit pname desktopName;
+    inherit (source) version;
+    src = fetchurl {
+      inherit (source) url hash;
+      name = "discord-phoenix-${selectedChannel}-${source.version}-${system}.distro";
+    };
+    passthru =
+      lib.optionalAttrs (channel == null) {
+        updateScript = {
+          command = ./update.sh;
+          supportedFeatures = [ "commit" ];
+        };
+      }
+      // lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
+        tests.noFHSEnv = mkLinux false;
+      };
+    meta = {
+      description = "Discord's native desktop client (${selectedChannel} channel)";
+      homepage = "https://discord.com/";
+      license = lib.licenses.unfree;
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      maintainers = [ lib.maintainers._4evy ];
+      platforms = lib.unique (
+        lib.concatMap (release: builtins.attrNames (channelSources release)) channels
+      );
+      mainProgram = pname;
+    };
+  };
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  callPackage ./darwin.nix platformArgs
+else
+  mkLinux useFHSEnv
diff --git a/pkgs/by-name/di/discord-phoenix/sources.json b/pkgs/by-name/di/discord-phoenix/sources.json
new file mode 100644
index 000000000000..c4771153a093
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/sources.json
@@ -0,0 +1,55 @@
+{
+  "canary": {
+    "aarch64-darwin": {
+      "version": "2.0.101441",
+      "url": "https://canary.dl2.discordapp.net/distro/phoenix/canary/osx/arm64/2.0.101441/full.distro",
+      "hash": "sha256:fa9447c77910d3c800ea8322f7151a2a83ca54a2244229ee32920d1cd472c0e7"
+    },
+    "x86_64-linux": {
+      "version": "2.0.101441",
+      "url": "https://canary.dl2.discordapp.net/distro/phoenix/canary/linux/x64/2.0.101441/full.distro",
+      "hash": "sha256:35f2d0fe8fc74e0e86d812c306e8dbe73796c776d5a14b32c87ff6f8b6ace3e4"
+    }
+  },
+  "development": {
+    "aarch64-darwin": {
+      "version": "2.0.101081",
+      "url": "https://development.dl2.discordapp.net/distro/phoenix/development/osx/arm64/2.0.101081/full.distro",
+      "hash": "sha256:21555e6dec2bcceb5e2b5efdb976d0f92d1a1e75192a4be76527dc17ea7bf831"
+    },
+    "aarch64-linux": {
+      "version": "2.0.2",
+      "url": "https://development.dl2.discordapp.net/distro/phoenix/development/linux/arm64/2.0.2/full.distro",
+      "hash": "sha256:86d0af33f9defaaae2e30450b5edc7518e26c1c74f3fedf28d051ff59846c403"
+    },
+    "x86_64-linux": {
+      "version": "2.0.101081",
+      "url": "https://development.dl2.discordapp.net/distro/phoenix/development/linux/x64/2.0.101081/full.distro",
+      "hash": "sha256:2be3fbdba3d3b467ded806071306d561c8cf4fe18463ac056d255991deb04cb6"
+    }
+  },
+  "ptb": {
+    "aarch64-darwin": {
+      "version": "2.0.101304",
+      "url": "https://ptb.dl2.discordapp.net/distro/phoenix/ptb/osx/arm64/2.0.101304/full.distro",
+      "hash": "sha256:c9ab5110807d9e64fe24344cf0479b3a73edbf984305c79ea9d3eab72c466605"
+    },
+    "x86_64-linux": {
+      "version": "2.0.101304",
+      "url": "https://ptb.dl2.discordapp.net/distro/phoenix/ptb/linux/x64/2.0.101304/full.distro",
+      "hash": "sha256:d5c91c410cacaba609aa23c389f2d199abd23a44f6076cc70f0f79810cf01184"
+    }
+  },
+  "stable": {
+    "aarch64-darwin": {
+      "version": "2.0.101321",
+      "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/osx/arm64/2.0.101321/full.distro",
+      "hash": "sha256:ba983368bb65394683e5b7fcad5e15800ddbc1ef2a480c165199131518e33e93"
+    },
+    "x86_64-linux": {
+      "version": "2.0.101321",
+      "url": "https://stable.dl2.discordapp.net/distro/phoenix/stable/linux/x64/2.0.101321/full.distro",
+      "hash": "sha256:50cbc79631bd1f426f01b775333c0c2d579aa4e565c227d8bbb5fe38c6128577"
+    }
+  }
+}
diff --git a/pkgs/by-name/di/discord-phoenix/update.sh b/pkgs/by-name/di/discord-phoenix/update.sh
new file mode 100755
index 000000000000..09fe9171605d
--- /dev/null
+++ b/pkgs/by-name/di/discord-phoenix/update.sh
@@ -0,0 +1,71 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq
+set -euo pipefail
+
+sources=$(dirname -- "$0")/sources.json
+work=$(mktemp -d "${sources}.XXXXXX")
+trap 'rm -rf -- "$work"' EXIT
+
+fetch() {
+  local system=$1 platform=$2 arch=$3 channel=$4
+  local key="$system-$channel"
+  local status
+  status=$(curl --silent --show-error --max-time 30 --get \
+    --output "$work/manifest" --write-out '%{http_code}' \
+    --data-urlencode "channel=$channel" --data-urlencode "platform=$platform" \
+    --data-urlencode "arch=$arch" https://updates.discord.com/distributions/phoenix/manifests/latest)
+  if [[ $status != 200 ]]; then
+    # Discord returns this response for unpublished ARM64 Linux channels
+    if [[ $system == aarch64-linux && $status == 500 &&
+      $(< "$work/manifest") == "could not build manifest" ]] &&
+      jq -e --arg channel "$channel" --arg system "$system" \
+        '.[$channel][$system] == null' "$sources" > /dev/null; then
+      return 0
+    fi
+    printf '%s: manifest request returned HTTP %s\n' "$key" "$status" >&2
+    return 1
+  fi
+
+  jq -e --arg key "$key" --arg system "$system" --arg target "$platform/$arch" --arg channel "$channel" '
+      if .required_modules == [] then .full
+      else error("\($key): standalone host cannot supply required_modules=\(.required_modules)")
+      end
+      | (.host_version | map(tostring) | join(".")) as $version
+      | select($version | test("^[0-9]+(\\.[0-9]+)+$"))
+      | select(.url == "https://\($channel).dl2.discordapp.net/distro/phoenix/\($channel)/\($target)/\($version)/full.distro")
+      | select(.package_sha256 | test("^[0-9a-f]{64}$"))
+      | {($channel): {($system): {version: $version, url, hash: ("sha256:" + .package_sha256)}}}' "$work/manifest" > "$work/$key.json"
+}
+
+for channel in canary development ptb stable; do
+  fetch aarch64-darwin osx arm64 "$channel"
+  fetch x86_64-linux linux x64 "$channel"
+  fetch aarch64-linux linux arm64 "$channel"
+done
+jq -s 'reduce .[] as $entry ({}; . * $entry)' "$work"/*.json > "$work/sources.json"
+
+changes=$(jq -n --slurpfile old "$sources" --slurpfile new "$work/sources.json" --arg file "$sources" '
+  $old[0] as $before | $new[0] as $after
+  | [
+      ($before * $after) | to_entries[]
+      | .key as $channel | .value | keys[] as $system
+      | $before[$channel][$system] as $from
+      | $after[$channel][$system] as $to
+      | select($from != $to)
+      | "\($channel) (\($system)): " +
+        (if $from.version == $to.version then "\($to.version) (source changed)"
+         else "\($from.version // "unavailable") -> \($to.version // "unavailable")"
+         end)
+    ] as $changes
+  | if $changes == [] then []
+    else [{
+      attrPath: "discord-phoenix",
+      files: [$file],
+      commitMessage: "discord-phoenix: update channel sources",
+      commitBody: ($changes | join("\n"))
+    }]
+    end')
+if [[ $changes != '[]' ]]; then
+  mv -- "$work/sources.json" "$sources"
+fi
+printf '%s\n' "$changes"
