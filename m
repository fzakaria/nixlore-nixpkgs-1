From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: program not starting
Date: Sat, 18 Jul 2026 15:15:21 +0000
Message-ID: <421018.c5011773068@nixpkgs.nixlore.dev>
In-Reply-To: <421018@nixpkgs.nixlore.dev>
References: <421018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421018#issuecomment-5011773068
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Just adding some information, I'm on latest NixOS 26.05 and it still fails to start, but now always!

Here's the complete log (when it doesn't work):
```log
Arduino IDE 2.3.7
Checking for frontend application configuration customizations. Module path: /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js, destination 'package.json': /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/package.json
[15485:0718/090609.303134:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[15485:0718/090609.303157:ERROR:select_file_dialog_linux_portal.cc(290)] Failed to read portal version property
Setting 'theia.frontend.config.appVersion' application configuration value to: "2.3.7" (type of string)
Setting 'theia.frontend.config.cliVersion' application configuration value to: "1.3.1" (type of string)
Setting 'theia.frontend.config.buildDate' application configuration value to: "2025-12-17T16:01:58.874Z" (type of string)
Frontend application configuration after modifications: {"applicationName":"Arduino IDE","defaultTheme":{"light":"arduino-theme","dark":"arduino-theme-dark"},"defaultIconTheme":"none","electron":{"windowOptions":{},"showWindowEarly":true,"splashScreenOptions":{},"uriScheme":"arduino-ide"},"defaultLocale":"","validatePreferencesSchema":false,"reloadOnReconnect":true,"uriScheme":"theia","preferences":{"window.title":"${rootName}${activeEditorShort}${appName}","files.autoSave":"afterDelay","editor.minimap.enabled":false,"editor.tabSize":2,"editor.scrollBeyondLastLine":false,"editor.quickSuggestions":{"other":false,"comments":false,"strings":false},"editor.maxTokenizationLineLength":500,"editor.bracketPairColorization.enabled":false,"breadcrumbs.enabled":false,"workbench.tree.renderIndentGuides":"none","explorer.compactFolders":false},"appVersion":"2.3.7","cliVersion":"1.3.1","buildDate":"2025-12-17T16:01:58.874Z"}
Starting backend process. PID: 15533
Showing main window early
Using browser-only version of superagent in non-browser environment
Configuration directory URI: 'file:///home/elrohirgt/.arduinoIDE'
Configuring to accept webviews on '^.+\.webview\..+$' hostname.
2026-07-18T15:06:10.006Z root INFO Backend u.initialize: 28.3 ms [Finished 0.558 s after backend start]
2026-07-18T15:06:10.006Z root INFO Backend Object.initialize: 26.9 ms [Finished 0.558 s after backend start]
2026-07-18T15:06:10.006Z root INFO Backend a.initialize: 1.1 ms [Finished 0.559 s after backend start]
2026-07-18T15:06:10.006Z root INFO Backend a.initialize: 0.8 ms [Finished 0.559 s after backend start]
2026-07-18T15:06:10.006Z root INFO Backend u.initialize: 1.1 ms [Finished 0.559 s after backend start]
2026-07-18T15:06:10.008Z root INFO Backend l.initialize: 28.1 ms [Finished 0.560 s after backend start]
2026-07-18T15:06:10.015Z root INFO configured all backend app contributions
2026-07-18T15:06:10.015Z root INFO Backend l.onStart: 1.1 ms [Finished 0.570 s after backend start]
2026-07-18T15:06:10.016Z root INFO Backend d.onStart: 0.1 ms [Finished 0.570 s after backend start]
2026-07-18T15:06:10.016Z root INFO Backend a.onStart: 0.3 ms [Finished 0.570 s after backend start]
2026-07-18T15:06:10.016Z config INFO >>> Initializing CLI configuration...
2026-07-18T15:06:10.016Z root INFO Backend x.onStart: 0.3 ms [Finished 0.570 s after backend start]
2026-07-18T15:06:10.016Z config INFO Loading CLI configuration from /home/elrohirgt/.arduinoIDE/arduino-cli.yaml...
2026-07-18T15:06:10.016Z daemon INFO Starting daemon from /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/resources/arduino-cli...
2026-07-18T15:06:10.016Z root INFO Backend w.onStart: 0.3 ms [Finished 0.571 s after backend start]
2026-07-18T15:06:10.016Z discovery-log INFO start
2026-07-18T15:06:10.016Z discovery-log INFO start new deferred
2026-07-18T15:06:10.017Z root INFO Backend v.onStart: 0.2 ms [Finished 0.571 s after backend start]
2026-07-18T15:06:10.017Z root INFO Backend a.onStart: 0.1 ms [Finished 0.571 s after backend start]
2026-07-18T15:06:10.020Z root INFO Theia app listening on http://127.0.0.1:46469.
2026-07-18T15:06:10.020Z root INFO Finished starting backend application: 3.1 ms [Finished 0.574 s after backend start]
Error: node-loader:
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at 95585 (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1529793)
    at __webpack_require__ (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1985395)
    at o._init (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1319333)
    at o.onDidChangeKeyboardLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1319683)
    at t.onDidChangeKeyboardLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1320061)
    at a.onStart (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:205197)
    at A.startContributions (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1599599)
    at Object.handler (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:1217741)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
2026-07-18T15:06:10.020Z root WARN The local plugin referenced by local-dir:/home/elrohirgt/.arduinoIDE/plugins does not exist.
2026-07-18T15:06:10.020Z root WARN The local plugin referenced by local-dir:/home/elrohirgt/.arduinoIDE/deployedPlugins does not exist.
2026-07-18T15:06:10.031Z config INFO Loaded CLI configuration: {"board_manager":{"additional_urls":[]}}
2026-07-18T15:06:10.031Z config INFO Loading fallback CLI configuration to get 'directories.data' and 'directories.user'
2026-07-18T15:06:10.040Z config ERROR Failed to initialize the CLI configuration. SyntaxError: Unexpected end of JSON input
    at JSON.parse (<anonymous>)
    at x.getFallbackCliConfig (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1050305)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
    at async x.loadCliConfig (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1049720)
    at async x.initConfig (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1048169)
2026-07-18T15:06:10.043Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="arduino-cli version 1.3.1"
2026-07-18T15:06:10.043Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Using config file: /home/elrohirgt/.arduinoIDE/arduino-cli.yaml"
time="2026-07-18T09:06:10-06:00" level=info msg="Executing `arduino-cli daemon`"
2026-07-18T15:06:10.052Z daemon INFO Daemon is now listening on 127.0.0.1:38225
{"IP":"127.0.0.1","Port":"38225"}
2026-07-18T15:06:10.052Z daemon INFO Daemon is running.
2026-07-18T15:06:10.087Z root INFO Resolve plugins list: 69.3 ms [Finished 0.641 s after backend start]
2026-07-18T15:06:10.090Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Checking signature" index=/home/elrohirgt/.arduino15/package_index.json signatureFile=/home/elrohirgt/.arduino15/package_index.json.sig trusted=true
time="2026-07-18T09:06:10-06:00" level=info msg="Loading hardware from: /home/elrohirgt/.arduino15/packages"
time="2026-07-18T09:06:10-06:00" level=info msg="Loading package arduino from: /home/elrohirgt/.arduino15/packages/arduino/hardware"
time="2026-07-18T09:06:10-06:00" level=info msg="Missing signature file" index=/home/elrohirgt/.arduino15/packages/arduino/hardware/avr/1.8.7/installed.json
2026-07-18T15:06:10.091Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Adding monitor tool" protocol=serial tool="builtin:serial-monitor"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded platform" platform="arduino:avr@1.8.7"
2026-07-18T15:06:10.092Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Missing signature file" index=/home/elrohirgt/.arduino15/packages/arduino/hardware/mbed_portenta/4.5.0/installed.json
2026-07-18T15:06:10.092Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Adding monitor tool" protocol=serial tool="builtin:serial-monitor"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded platform" platform="arduino:mbed_portenta@4.5.0"
time="2026-07-18T09:06:10-06:00" level=info msg="Checking existence of 'tools' path: /home/elrohirgt/.arduino15/packages/arduino/tools"
time="2026-07-18T09:06:10-06:00" level=info msg="Loading tools from dir: /home/elrohirgt/.arduino15/packages/arduino/tools"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:adb@32.0.0"
2026-07-18T15:06:10.092Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:arduinoOTA@1.3.0"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:arm-none-eabi-gcc@7-2017q4"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:avr-gcc@7.3.0-atmel3.6.1-arduino7"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:avrdude@8.0.0-arduino1"
2026-07-18T15:06:10.092Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:dfu-util@0.10.0-arduino1"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:imgtool@1.8.0-arduino.2"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="arduino:openocd@0.11.0-arduino2"
2026-07-18T15:06:10.093Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Loading package builtin from: /home/elrohirgt/.arduino15/packages/builtin"
time="2026-07-18T09:06:10-06:00" level=info msg="Checking existence of 'tools' path: /home/elrohirgt/.arduino15/packages/builtin/tools"
time="2026-07-18T09:06:10-06:00" level=info msg="Loading tools from dir: /home/elrohirgt/.arduino15/packages/builtin/tools"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="builtin:ctags@5.8-arduino11"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="builtin:dfu-discovery@0.1.2"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="builtin:mdns-discovery@1.0.12"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="builtin:mdns-discovery@1.1.0"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="builtin:serial-discovery@1.4.3"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="builtin:serial-discovery@1.5.1"
time="2026-07-18T09:06:10-06:00" level=info msg="Loaded tool" tool="builtin:serial-monitor@0.15.0"
2026-07-18T15:06:10.097Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Adding libraries dir" dir=/home/elrohirgt/.arduino15/packages/arduino/hardware/mbed_portenta/4.5.0/libraries isSingleLibrary=false location=platform
time="2026-07-18T09:06:10-06:00" level=info msg="Adding libraries dir" dir=/home/elrohirgt/.arduino15/packages/arduino/hardware/avr/1.8.7/libraries isSingleLibrary=false location=platform
time="2026-07-18T09:06:10-06:00" level=info msg="Loading libraries index file" index=/home/elrohirgt/.arduino15/library_index.json
2026-07-18T15:06:10.433Z daemon INFO time="2026-07-18T09:06:10-06:00" level=info msg="Adding libraries dir" dir=/home/elrohirgt/.arduino15/libraries isSingleLibrary=false location=ide
time="2026-07-18T09:06:10-06:00" level=info msg="Adding libraries dir" dir=/home/elrohirgt/Arduino/libraries isSingleLibrary=false location=user
2026-07-18T15:06:10.507Z root INFO Deploy plugins list: 490.0 ms [Finished 1.062 s after backend start]
2026-07-18T15:06:10.766Z root INFO creating connection for 1
2026-07-18T15:06:11.651Z root ERROR Error: node-loader:
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at 95585 (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:6460153)
    at __webpack_require__ (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:7025518)
    at r._init (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531051)
    at r.getCurrentKeyboardLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531250)
    at t.getCurrentKeyboardLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531657)
    at s.getNativeLayoutSync (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826712)
    at s.getNativeLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826653)
    at u.onRequest (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934963)
    at c.requestHandler (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934782)
    at c.handleRequest (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:521693)
2026-07-18T15:06:11.651Z root ERROR TypeError: Cannot read properties of null (reading 'getKeyMap')
    at r.getKeyMap (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531136)
    at t.getKeyMap (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531717)
    at s.getNativeLayoutSync (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826749)
    at s.getNativeLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826653)
    at u.onRequest (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934963)
    at c.requestHandler (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934782)
    at c.handleRequest (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:521693)
    at c.handleMessage (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:519595)
    at /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:519229
    at /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:6411167
2026-07-18T15:06:11.652Z root WARN A command editor.action.toggleStickyScroll is already registered.
Opening channel for service path '/services/electron-window'.
Opening channel for service path '/services/ide-updater'.
2026-07-18T15:06:11.781Z root WARN Frontend keybindings.onStart took longer than the expected maximum 100 milliseconds: 123.1 ms [Finished 1.744 s after frontend start]
2026-07-18T15:06:11.858Z root INFO Start frontend contributions: 343.8 ms [Finished 1.786 s after frontend start]
2026-07-18T15:06:11.858Z root INFO Changed application state from 'init' to 'started_contributions'.
2026-07-18T15:06:12.004Z root INFO Changed application state from 'started_contributions' to 'attached_shell'.
2026-07-18T15:06:12.005Z root INFO >>> Restoring the layout state...
2026-07-18T15:06:12.114Z root INFO [feedbb79-faf2-4143-b94d-6434f3422fff] Waiting for backend deployment: 301.4 ms [Finished 2.083 s after frontend start]
2026-07-18T15:06:12.247Z root INFO [hosted-plugin: 15654] PLUGIN_HOST(15654) starting instance
2026-07-18T15:06:12.257Z root INFO [hosted-plugin: 15654] [Object: null prototype] {}
2026-07-18T15:06:13.510Z root INFO [feedbb79-faf2-4143-b94d-6434f3422fff] Sync of 23 plugins: 1398.4 ms [Finished 3.481 s after frontend start]
Closing channel on service path '/services/electron-window'.
Closing channel on service path '/services/ide-updater'.
Stored workspaces roots: 
No sketches were scheduled for deletion.
```Here's the log when it does work!
```log
Arduino IDE 2.3.7
Checking for frontend application configuration customizations. Module path: /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js, destination 'package.json': /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/package.json
[16745:0718/090907.987120:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[16745:0718/090907.987160:ERROR:select_file_dialog_linux_portal.cc(290)] Failed to read portal version property
Setting 'theia.frontend.config.appVersion' application configuration value to: "2.3.7" (type of string)
Setting 'theia.frontend.config.cliVersion' application configuration value to: "1.3.1" (type of string)
Setting 'theia.frontend.config.buildDate' application configuration value to: "2025-12-17T16:01:58.874Z" (type of string)
Frontend application configuration after modifications: {"applicationName":"Arduino IDE","defaultTheme":{"light":"arduino-theme","dark":"arduino-theme-dark"},"defaultIconTheme":"none","electron":{"windowOptions":{},"showWindowEarly":true,"splashScreenOptions":{},"uriScheme":"arduino-ide"},"defaultLocale":"","validatePreferencesSchema":false,"reloadOnReconnect":true,"uriScheme":"theia","preferences":{"window.title":"${rootName}${activeEditorShort}${appName}","files.autoSave":"afterDelay","editor.minimap.enabled":false,"editor.tabSize":2,"editor.scrollBeyondLastLine":false,"editor.quickSuggestions":{"other":false,"comments":false,"strings":false},"editor.maxTokenizationLineLength":500,"editor.bracketPairColorization.enabled":false,"breadcrumbs.enabled":false,"workbench.tree.renderIndentGuides":"none","explorer.compactFolders":false},"appVersion":"2.3.7","cliVersion":"1.3.1","buildDate":"2025-12-17T16:01:58.874Z"}
Starting backend process. PID: 16787
Showing main window early
Using browser-only version of superagent in non-browser environment
Configuration directory URI: 'file:///home/elrohirgt/.arduinoIDE'
Configuring to accept webviews on '^.+\.webview\..+$' hostname.
2026-07-18T15:09:08.583Z root INFO Backend u.initialize: 26.8 ms [Finished 0.520 s after backend start]
2026-07-18T15:09:08.583Z root INFO Backend Object.initialize: 25.4 ms [Finished 0.520 s after backend start]
2026-07-18T15:09:08.583Z root INFO Backend a.initialize: 1.4 ms [Finished 0.520 s after backend start]
2026-07-18T15:09:08.583Z root INFO Backend a.initialize: 1.2 ms [Finished 0.520 s after backend start]
2026-07-18T15:09:08.583Z root INFO Backend u.initialize: 1.8 ms [Finished 0.521 s after backend start]
2026-07-18T15:09:08.585Z root INFO Backend l.initialize: 26.8 ms [Finished 0.522 s after backend start]
2026-07-18T15:09:08.591Z root INFO configured all backend app contributions
2026-07-18T15:09:08.592Z root INFO Backend l.onStart: 1.2 ms [Finished 0.530 s after backend start]
2026-07-18T15:09:08.592Z root INFO Backend d.onStart: 0.2 ms [Finished 0.530 s after backend start]
2026-07-18T15:09:08.593Z root INFO Backend a.onStart: 0.6 ms [Finished 0.531 s after backend start]
2026-07-18T15:09:08.593Z config INFO >>> Initializing CLI configuration...
2026-07-18T15:09:08.593Z root INFO Backend x.onStart: 0.3 ms [Finished 0.531 s after backend start]
2026-07-18T15:09:08.593Z config INFO Loading CLI configuration from /home/elrohirgt/.arduinoIDE/arduino-cli.yaml...
2026-07-18T15:09:08.593Z daemon INFO Starting daemon from /nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/resources/arduino-cli...
2026-07-18T15:09:08.593Z root INFO Backend w.onStart: 0.4 ms [Finished 0.532 s after backend start]
2026-07-18T15:09:08.593Z discovery-log INFO start
2026-07-18T15:09:08.593Z discovery-log INFO start new deferred
2026-07-18T15:09:08.593Z root INFO Backend v.onStart: 0.3 ms [Finished 0.532 s after backend start]
2026-07-18T15:09:08.593Z root INFO Backend a.onStart: 0.1 ms [Finished 0.532 s after backend start]
2026-07-18T15:09:08.596Z root INFO Theia app listening on http://127.0.0.1:43173.
2026-07-18T15:09:08.596Z root INFO Finished starting backend application: 2.8 ms [Finished 0.535 s after backend start]
Error: node-loader:
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at 95585 (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1529793)
    at __webpack_require__ (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1985395)
    at o._init (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1319333)
    at o.onDidChangeKeyboardLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1319683)
    at t.onDidChangeKeyboardLayout (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1320061)
    at a.onStart (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:205197)
    at A.startContributions (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1599599)
    at Object.handler (/nix/store/46lxasdmdz7wv5sf498ij3lnjxawvppk-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:1217741)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
2026-07-18T15:09:08.597Z root WARN The local plugin referenced by local-dir:/home/elrohirgt/.arduinoIDE/plugins does not exist.
2026-07-18T15:09:08.597Z root WARN The local plugin referenced by local-dir:/home/elrohirgt/.arduinoIDE/deployedPlugins does not exist.
2026-07-18T15:09:08.609Z config INFO Loaded CLI configuration: {"board_manager":{"additional_urls":[]}}
2026-07-18T15:09:08.609Z config INFO Loading fallback CLI configuration to get 'directories.data' and 'directories.user'
2026-07-18T15:09:08.617Z config INFO Loaded fallback CLI configuration: {"directories":{"user":"/home/elrohirgt/Arduino","data":"/home/elrohirgt/.arduino15"}}
2026-07-18T15:09:08.618Z config INFO Merged CLI configuration with the fallback: {"directories":{"user":"/home/elrohirgt/Arduino","data":"/home/elrohirgt/.arduino15"},"board_manager":{"additional_urls":[]}}
2026-07-18T15:09:08.618Z config INFO Loaded the CLI configuration.
2026-07-18T15:09:08.619Z config INFO Mapped the CLI configuration: {"dataDirUri":"file:///home/elrohirgt/.arduino15","sketchDirUri":"file:///home/elrohirgt/Arduino","additionalUrls":[],"network":"none","locale":"en"}
2026-07-18T15:09:08.619Z config INFO Validating the CLI configuration...
2026-07-18T15:09:08.619Z config INFO The CLI config is valid.
2026-07-18T15:09:08.619Z config INFO <<< Initialized the CLI configuration.
2026-07-18T15:09:08.630Z daemon INFO time="2026-07-18T09:09:08-06:00" level=info msg="arduino-cli version 1.3.1"
time="2026-07-18T09:09:08-06:00" level=info msg="Using config file: /home/elrohirgt/.arduinoIDE/arduino-cli.yaml"
time="2026-07-18T09:09:08-06:00" level=info msg="Executing `arduino-cli daemon`"
Daemon is now listening on 127.0.0.1:39047
{"IP":"127.0.0.1","Port":"39047"}
2026-07-18T15:09:08.630Z daemon INFO Daemon is running.
2026-07-18T15:09:08.658Z root INFO Resolve plugins list: 63.4 ms [Finished 0.597 s after backend start]
2026-07-18T15:09:08.663Z daemon INFO time="2026-07-18T09:09:08-06:00" level=info msg="Checking signature" index=/home/elrohirgt/.arduino15/package_index.json signatureFile=/home/elrohirgt/.arduino15/package_index.json.sig trusted=true
2026-07-18T15:09:08.664Z daemon INFO time="2026-07-18T09:09:08-06:00" level=info msg="Loading hardware from: /home/elrohirgt/.arduino15/packages"
2026-07-18T15:09:08.664Z daemon INFO time="2026-07-18T09:09:08-06:00" level=info msg="Loading package arduino from: /home/elrohirgt/.arduino15/packages/arduino/hardware"
2026-07-18T15:09:08.665Z daemon INFO time="2026-07-18T09:09:08-06:00" level=info msg="Missing signature file" index=/home/elrohirgt/.arduino15/packages/arduino/hardware/avr/1.8.7/installed.json
2026-07-18T15:09:08.665Z daemon INFO time="2026-07-18T09:09:08-06:00" level=info msg="Adding monitor tool" protocol=serial tool="builtin:serial-monitor"
```
