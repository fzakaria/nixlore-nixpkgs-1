From: "int0h" <int0h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: arduino-ide crashes with segfault/libxkbfile
Date: Sat, 17 May 2025 21:32:44 +0000
Message-ID: <407966.c2888592862@nixpkgs.nixlore.dev>
In-Reply-To: <407966@nixpkgs.nixlore.dev>
References: <407966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407966#issuecomment-2888592862
X-GitHub-Login: int0h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 sure. I tried your command it launches and looks ok (to the extend my fix works at least). Here's the output:
```
Arduino IDE 2.3.6
Checking for frontend application configuration customizations. Module path: /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js, destination 'package.json': /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/package.json
Setting 'theia.frontend.config.appVersion' application configuration value to: "2.3.6" (type of string)
Setting 'theia.frontend.config.cliVersion' application configuration value to: "1.2.0" (type of string)
Setting 'theia.frontend.config.buildDate' application configuration value to: "2025-04-09T11:24:04.835Z" (type of string)
Frontend application configuration after modifications: {"applicationName":"Arduino IDE","defaultTheme":{"light":"arduino-theme","dark":"arduino-theme-dark"},"defaultIconTheme":"none","electron":{"windowOptions":{},"showWindowEarly":true,"splashScreenOptions":{},"uriScheme":"arduino-ide"},"defaultLocale":"","validatePreferencesSchema":false,"reloadOnReconnect":true,"uriScheme":"theia","preferences":{"window.title":"${rootName}${activeEditorShort}${appName}","files.autoSave":"afterDelay","editor.minimap.enabled":false,"editor.tabSize":2,"editor.scrollBeyondLastLine":false,"editor.quickSuggestions":{"other":false,"comments":false,"strings":false},"editor.maxTokenizationLineLength":500,"editor.bracketPairColorization.enabled":false,"breadcrumbs.enabled":false,"workbench.tree.renderIndentGuides":"none","explorer.compactFolders":false},"appVersion":"2.3.6","cliVersion":"1.2.0","buildDate":"2025-04-09T11:24:04.835Z"}
Starting backend process. PID: 119520
Showing main window early
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Using browser-only version of superagent in non-browser environment
Configuration directory URI: 'file:///home/int/.arduinoIDE'
Configuring to accept webviews on '^.+\.webview\..+$' hostname.
2025-05-17T21:25:12.627Z root INFO Backend u.initialize: 28.8 ms [Finished 0.432 s after backend start]
2025-05-17T21:25:12.627Z root INFO Backend Object.initialize: 23.6 ms [Finished 0.432 s after backend start]
2025-05-17T21:25:12.627Z root INFO Backend a.initialize: 1.0 ms [Finished 0.432 s after backend start]
2025-05-17T21:25:12.627Z root INFO Backend a.initialize: 0.8 ms [Finished 0.432 s after backend start]
2025-05-17T21:25:12.627Z root INFO Backend u.initialize: 1.0 ms [Finished 0.432 s after backend start]
2025-05-17T21:25:12.629Z root INFO Backend l.initialize: 24.5 ms [Finished 0.433 s after backend start]
2025-05-17T21:25:12.635Z root INFO configured all backend app contributions
2025-05-17T21:25:12.635Z root INFO Backend l.onStart: 0.9 ms [Finished 0.440 s after backend start]
2025-05-17T21:25:12.635Z root INFO Backend d.onStart: 0.1 ms [Finished 0.441 s after backend start]
2025-05-17T21:25:12.636Z root INFO Backend a.onStart: 0.3 ms [Finished 0.441 s after backend start]
2025-05-17T21:25:12.636Z config INFO >>> Initializing CLI configuration...
2025-05-17T21:25:12.636Z root INFO Backend x.onStart: 0.3 ms [Finished 0.441 s after backend start]
2025-05-17T21:25:12.636Z config INFO Loading CLI configuration from /home/int/.arduinoIDE/arduino-cli.yaml...
2025-05-17T21:25:12.636Z daemon INFO Starting daemon from /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/resources/arduino-cli...
2025-05-17T21:25:12.636Z root INFO Backend w.onStart: 0.2 ms [Finished 0.442 s after backend start]
2025-05-17T21:25:12.636Z discovery-log INFO start
2025-05-17T21:25:12.636Z discovery-log INFO start new deferred
2025-05-17T21:25:12.636Z root INFO Backend v.onStart: 0.1 ms [Finished 0.442 s after backend start]
2025-05-17T21:25:12.636Z root INFO Backend a.onStart: 0.1 ms [Finished 0.442 s after backend start]
2025-05-17T21:25:12.639Z root INFO Theia app listening on http://127.0.0.1:38405.
2025-05-17T21:25:12.639Z root INFO Finished starting backend application: 2.4 ms [Finished 0.444 s after backend start]
Error: node-loader:
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at 95585 (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:8:1529780)
    at __webpack_require__ (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:8:1985382)
    at o._init (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:5:1319254)
    at o.onDidChangeKeyboardLayout (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:5:1319604)
    at t.onDidChangeKeyboardLayout (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:5:1319982)
    at a.onStart (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:2:205197)
    at A.startContributions (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:8:1599586)
    at Object.handler (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/electron-main.js:2:1217714)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
2025-05-17T21:25:12.639Z root WARN The local plugin referenced by local-dir:/home/int/.arduinoIDE/plugins does not exist.
2025-05-17T21:25:12.639Z root WARN The local plugin referenced by local-dir:/home/int/.arduinoIDE/deployedPlugins does not exist.
2025-05-17T21:25:12.642Z config INFO Loaded CLI configuration: {"board_manager":{"additional_urls":["https://github.com/earlephilhower/arduino-pico/releases/download/global/package_rp2040_index.json"]},"directories":{"builtin":{"libraries":"/home/int/.arduino15/libraries"},"data":"/home/int/.arduino15","user":"/home/int/Arduino"},"locale":"en"}
2025-05-17T21:25:12.642Z config INFO 'directories.data' and 'directories.user' are set in the CLI configuration model.
2025-05-17T21:25:12.642Z config INFO Loaded the CLI configuration.
2025-05-17T21:25:12.648Z config INFO Mapped the CLI configuration: {"dataDirUri":"file:///home/int/.arduino15","sketchDirUri":"file:///home/int/Arduino","additionalUrls":["https://github.com/earlephilhower/arduino-pico/releases/download/global/package_rp2040_index.json"],"network":"none","locale":"en"}
2025-05-17T21:25:12.648Z config INFO Validating the CLI configuration...
2025-05-17T21:25:12.649Z config INFO The CLI config is valid.
2025-05-17T21:25:12.649Z config INFO <<< Initialized the CLI configuration.
2025-05-17T21:25:12.653Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="arduino-cli version 1.2.0"
time="2025-05-17T23:25:12+02:00" level=info msg="Using config file: /home/int/.arduinoIDE/arduino-cli.yaml"
time="2025-05-17T23:25:12+02:00" level=info msg="Executing `arduino-cli daemon`"
2025-05-17T21:25:12.660Z daemon INFO Daemon is now listening on 127.0.0.1:40361
{"IP":"127.0.0.1","Port":"40361"}
2025-05-17T21:25:12.660Z daemon INFO Daemon is running.
2025-05-17T21:25:12.680Z root INFO Resolve plugins list: 43.0 ms [Finished 0.486 s after backend start]
2025-05-17T21:25:12.684Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Checking signature" index=/home/int/.arduino15/package_index.json signatureFile=/home/int/.arduino15/package_index.json.sig trusted=true
2025-05-17T21:25:12.688Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Missing signature file" index=/home/int/.arduino15/package_rp2040_index.json
2025-05-17T21:25:12.689Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Loading hardware from: /home/int/.arduino15/packages"
time="2025-05-17T23:25:12+02:00" level=info msg="Loading package builtin from: /home/int/.arduino15/packages/builtin"
time="2025-05-17T23:25:12+02:00" level=info msg="Checking existence of 'tools' path: /home/int/.arduino15/packages/builtin/tools"
time="2025-05-17T23:25:12+02:00" level=info msg="Loading tools from dir: /home/int/.arduino15/packages/builtin/tools"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="builtin:ctags@5.8-arduino11"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="builtin:dfu-discovery@0.1.2"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="builtin:mdns-discovery@1.0.9"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="builtin:serial-discovery@1.4.1"
2025-05-17T21:25:12.689Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="builtin:serial-monitor@0.15.0"
2025-05-17T21:25:12.689Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Loading package rp2040 from: /home/int/.arduino15/packages/rp2040/hardware"
2025-05-17T21:25:12.694Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Missing signature file" index=/home/int/.arduino15/packages/rp2040/hardware/rp2040/4.5.3/installed.json
2025-05-17T21:25:12.758Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Adding monitor tool" protocol=serial tool="builtin:serial-monitor"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded platform" platform="rp2040:rp2040@4.5.3"
time="2025-05-17T23:25:12+02:00" level=info msg="Checking existence of 'tools' path: /home/int/.arduino15/packages/rp2040/tools"
time="2025-05-17T23:25:12+02:00" level=info msg="Loading tools from dir: /home/int/.arduino15/packages/rp2040/tools"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="rp2040:pqt-gcc@4.0.1-8ec9d6f"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="rp2040:pqt-gcc-riscv@4.0.1-8ec9d6f"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="rp2040:pqt-mklittlefs@4.0.1-8ec9d6f"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="rp2040:pqt-openocd@4.0.1-8ec9d6f"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="rp2040:pqt-picotool@4.0.1-8ec9d6f"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="rp2040:pqt-pioasm@4.0.1-8ec9d6f"
time="2025-05-17T23:25:12+02:00" level=info msg="Loaded tool" tool="rp2040:pqt-python3@1.0.1-base-3a57aed-1"
time="2025-05-17T23:25:12+02:00" level=info msg="Searching tools required for platform rp2040:rp2040@4.5.3"
time="2025-05-17T23:25:12+02:00" level=info msg="Adding libraries dir" dir=/home/int/.arduino15/packages/rp2040/hardware/rp2040/4.5.3/libraries isSingleLibrary=false location=platform
time="2025-05-17T23:25:12+02:00" level=info msg="Loading libraries index file" index=/home/int/.arduino15/library_index.json
2025-05-17T21:25:12.956Z daemon INFO time="2025-05-17T23:25:12+02:00" level=info msg="Adding libraries dir" dir=/home/int/.arduino15/libraries isSingleLibrary=false location=ide
time="2025-05-17T23:25:12+02:00" level=info msg="Adding libraries dir" dir=/home/int/Arduino/libraries isSingleLibrary=false location=user
2025-05-17T21:25:12.977Z discovery-log INFO start resolved watching
2025-05-17T21:25:12.988Z daemon INFO time="2025-05-17T23:25:12+02:00" level=error msg="Waiting discovery process termination: exit status 127" discovery=rp2040
time="2025-05-17T23:25:12+02:00" level=error msg="Stopped decode loop: EOF" discovery=rp2040
time="2025-05-17T23:25:12+02:00" level=error msg="Discovery rp2040 failed to run: discovery rp2040 process not started: calling HELLO: EOF"
2025-05-17T21:25:13.020Z root INFO Deploy plugins list: 382.8 ms [Finished 0.826 s after backend start]
2025-05-17T21:25:13.163Z root INFO creating connection for 1
2025-05-17T21:25:13.724Z root ERROR Error: node-loader:
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at 95585 (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:6468723)
    at __webpack_require__ (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:7034640)
    at r._init (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4537535)
    at r.getCurrentKeyboardLayout (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4537734)
    at t.getCurrentKeyboardLayout (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4538141)
    at s.getNativeLayoutSync (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:1830040)
    at s.getNativeLayout (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:1829981)
    at u.onRequest (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4942964)
    at c.requestHandler (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4942783)
    at c.handleRequest (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:524486)
2025-05-17T21:25:13.725Z root ERROR TypeError: Cannot read properties of null (reading 'getKeyMap')
    at r.getKeyMap (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4537620)
    at t.getKeyMap (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4538201)
    at s.getNativeLayoutSync (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:1830077)
    at s.getNativeLayout (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:1829981)
    at u.onRequest (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4942964)
    at c.requestHandler (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:4942783)
    at c.handleRequest (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:524486)
    at c.handleMessage (/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:522388)
    at /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:522022
    at /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/main.js:2:6419737
2025-05-17T21:25:13.725Z root WARN A command editor.action.toggleStickyScroll is already registered.
Opening channel for service path '/services/electron-window'.
Opening channel for service path '/services/ide-updater'.
2025-05-17T21:25:13.812Z root INFO Start frontend contributions: 192.7 ms [Finished 1.151 s after frontend start]
2025-05-17T21:25:13.812Z root INFO Changed application state from 'init' to 'started_contributions'.
2025-05-17T21:25:13.848Z root INFO Changed application state from 'started_contributions' to 'attached_shell'.
2025-05-17T21:25:13.848Z root INFO >>> Restoring the layout state...
2025-05-17T21:25:13.873Z root INFO [187f45ce-4f07-4ccf-ab53-9879a928e6cd] Waiting for backend deployment: 78.9 ms [Finished 1.226 s after frontend start]
2025-05-17T21:25:14.359Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635) starting instance
[Object: null prototype] {}
2025-05-17T21:25:14.815Z root INFO [187f45ce-4f07-4ccf-ab53-9879a928e6cd] Sync of 23 plugins: 943.4 ms [Finished 2.170 s after frontend start]
2025-05-17T21:25:14.825Z root INFO <<< Nothing to restore.
2025-05-17T21:25:14.882Z root INFO Initialize the workbench layout: 998.7 ms [Finished 2.202 s after frontend start]
2025-05-17T21:25:14.883Z root INFO Changed application state from 'attached_shell' to 'initialized_layout'.
2025-05-17T21:25:14.884Z root INFO [187f45ce-4f07-4ccf-ab53-9879a928e6cd] Loading plugin contributions
2025-05-17T21:25:14.884Z root INFO [187f45ce-4f07-4ccf-ab53-9879a928e6cd] Load contributions of 23 plugins: 26.7 ms [Finished 2.237 s after frontend start]
2025-05-17T21:25:14.929Z root WARN 'cpp' language is remapped from 'source.cpp.embedded.macro' to 'source.cpp' scope
2025-05-17T21:25:14.929Z root WARN a registered grammar configuration for 'cpp' language is overridden
2025-05-17T21:25:15.198Z root ERROR [hosted-plugin: 119635] Conflict in settings file Default: Ignoring cortex-debug.armToolchainPath.linux as cortex-debug.armToolchainPath is null
2025-05-17T21:25:15.198Z root ERROR [hosted-plugin: 119635] Conflict in settings file Default: Ignoring cortex-debug.armToolchainPath.osx as cortex-debug.armToolchainPath is null
Conflict in settings file Default: Ignoring cortex-debug.armToolchainPath.windows as cortex-debug.armToolchainPath is null
Conflict in settings file Default: Ignoring cortex-debug.JLinkGDBServerPath.linux as cortex-debug.JLinkGDBServerPath is null
Conflict in settings file Default: Ignoring cortex-debug.JLinkGDBServerPath.osx as cortex-debug.JLinkGDBServerPath is null
Conflict in settings file Default: Ignoring cortex-debug.JLinkGDBServerPath.windows as cortex-debug.JLinkGDBServerPath is null
Conflict in settings file Default: Ignoring cortex-debug.openocdPath.linux as cortex-debug.openocdPath is null
Conflict in settings file Default: Ignoring cortex-debug.openocdPath.osx as cortex-debug.openocdPath is null
Conflict in settings file Default: Ignoring cortex-debug.openocdPath.windows as cortex-debug.openocdPath is null
Conflict in settings file Default: Ignoring cortex-debug.pyocdPath.linux as cortex-debug.pyocdPath is null
Conflict in settings file Default: Ignoring cortex-debug.pyocdPath.osx as cortex-debug.pyocdPath is null
Conflict in settings file Default: Ignoring cortex-debug.pyocdPath.windows as cortex-debug.pyocdPath is null
Conflict in settings file Default: Ignoring cortex-debug.PEGDBServerPath.linux as cortex-debug.PEGDBServerPath is null
Conflict in settings file Default: Ignoring cortex-debug.PEGDBServerPath.osx as cortex-debug.PEGDBServerPath is null
Conflict in settings file Default: Ignoring cortex-debug.PEGDBServerPath.windows as cortex-debug.PEGDBServerPath is null
Conflict in settings file Default: Ignoring cortex-debug.stutilPath.linux as cortex-debug.stutilPath is null
Conflict in settings file Default: Ignoring cortex-debug.stutilPath.osx as cortex-debug.stutilPath is null
Conflict in settings file Default: Ignoring cortex-debug.stutilPath.windows as cortex-debug.stutilPath is null
Conflict in settings file Default: Ignoring cortex-debug.stlinkPath.linux as cortex-debug.stlinkPath is null
Conflict in settings file Default: Ignoring cortex-debug.stlinkPath.osx as cortex-debug.stlinkPath is null
Conflict in settings file Default: Ignoring cortex-debug.stlinkPath.windows as cortex-debug.stlinkPath is null
Conflict in settings file Default: Ignoring cortex-debug.stm32cubeprogrammer.linux as cortex-debug.stm32cubeprogrammer is null
2025-05-17T21:25:15.198Z root ERROR [hosted-plugin: 119635] Conflict in settings file Default: Ignoring cortex-debug.stm32cubeprogrammer.osx as cortex-debug.stm32cubeprogrammer is null
Conflict in settings file Default: Ignoring cortex-debug.stm32cubeprogrammer.windows as cortex-debug.stm32cubeprogrammer is null
2025-05-17T21:25:15.260Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): PluginManagerExtImpl/init()
2025-05-17T21:25:15.262Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-arduino-api@0.1.2 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.315Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(json-language-features@1.88.1 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.319Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(cortex-debug@1.5.1 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.319Z root INFO [hosted-plugin: 119635] Debugger contribution has been registered: cortex-debug
2025-05-17T21:25:15.321Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-arduino-tools@0.1.3 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.322Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(cpp@1.88.1 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.324Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(json@1.88.1 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.325Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-bg@1.48.3 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.328Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-cs@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.329Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-de@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.329Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-es@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.330Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-fr@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.330Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-hu@1.48.3 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.330Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-it@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.331Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-ja@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.331Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-ko@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.331Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-nl@1.48.3 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.331Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-pl@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.332Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-pt-BR@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.332Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-ru@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.332Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-tr@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.332Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-uk@1.48.3 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.332Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-zh-hans@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.333Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): initializing(vscode-language-pack-zh-hant@1.96.0 with /nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/lib/backend/plugin-vscode-init)
2025-05-17T21:25:15.417Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): PluginManagerExtImpl/loadPlugin(/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/plugins/vscode-builtin-json-language-features/extension/client/dist/node/jsonClientMain)
2025-05-17T21:25:15.460Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): PluginManagerExtImpl/loadPlugin(/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/plugins/vscode-arduino-api/extension/dist/extension.js)
2025-05-17T21:25:15.462Z root INFO [hosted-plugin: 119635] calling activation function on Arduino IDE API for VS Code extensions
2025-05-17T21:25:15.466Z root INFO [187f45ce-4f07-4ccf-ab53-9879a928e6cd] Starting plugins.
2025-05-17T21:25:15.492Z root INFO [hosted-plugin: 119635] PLUGIN_HOST(119635): PluginManagerExtImpl/loadPlugin(/nix/store/srz64a9f73wwb2y5srfgq8jasl4l49nd-arduino-ide-2.3.6-extracted/resources/app/plugins/cortex-debug/extension/dist/extension.js)
2025-05-17T21:25:15.522Z root INFO [hosted-plugin: 119635] Debug configuration provider has been registered: cortex-debug, trigger: 1
2025-05-17T21:25:15.523Z root INFO [hosted-plugin: 119635] calling activation function on Cortex-Debug
2025-05-17T21:25:15.525Z root INFO [hosted-plugin: 119635] GDB server console created
2025-05-17T21:25:15.530Z root INFO [187f45ce-4f07-4ccf-ab53-9879a928e6cd] Start of 23 plugins: 565.5 ms [Finished 2.886 s after frontend start]
2025-05-17T21:25:15.629Z root INFO [hosted-plugin: 119635] calling activation function on JSON Language Features (built-in)
2025-05-17T21:25:15.866Z root INFO Frontend application start: 2173.6 ms [Finished 3.672 s after backend start]
2025-05-17T21:25:15.891Z root INFO Replace loading indicator with ready workbench UI (animation): 831.0 ms [Finished 3.071 s after frontend start]
Checking for update
2025-05-17T21:25:15.894Z root INFO Changed application state from 'initialized_layout' to 'ready'.
2025-05-17T21:25:15.894Z root WARN Linked preference "workbench.colorCustomizations" not found.
2025-05-17T21:25:16.235Z root ERROR ---- !!!SLOW!!! DURATION: search took 341.665 ms. Args: [{"type":"Updatable"}] ----
Update for version 2.3.6 is not available (latest version: 2.3.6, downgrade is allowed).
```
It still complains `libxkbfile.so.1` (and lots of other things 😵‍💫) but does not crash. (maybe it was not the root cause of crashing in my case as well).

I guess the issue might be considered resolved 👍
Thanks!
