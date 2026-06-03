From: "gebi" <gebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: program not starting
Date: Wed, 03 Jun 2026 16:53:42 +0000
Message-ID: <421018.c4614775381@nixpkgs.nixlore.dev>
In-Reply-To: <421018@nixpkgs.nixlore.dev>
References: <421018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421018#issuecomment-4614775381
X-GitHub-Login: gebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFYI... it also does not work here, but it seems it's a different problem (running nix on debian)

It starts / shows a window, shows the start animation (arduion log), then for a brief moment shows the menu bar, then the window get's empty and stays like that.

**logs for cmd** `nixgl nix run nixpkgs#arduino-ide -- --add-flags "--no-sandbox"` (no difference if i add no-sandbox or not)
```
Arduino IDE 2.3.7
Checking for frontend application configuration customizations. Module path: /nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js, destination 'package.json': /nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/package.json
Setting 'theia.frontend.config.appVersion' application configuration value to: "2.3.7" (type of string)
Setting 'theia.frontend.config.cliVersion' application configuration value to: "1.3.1" (type of string)
Setting 'theia.frontend.config.buildDate' application configuration value to: "2025-12-17T16:01:58.874Z" (type of string)
Frontend application configuration after modifications: {"applicationName":"Arduino IDE","defaultTheme":{"light":"arduino-theme","dark":"arduino-theme-dark"},"defaultIconTheme":"none","electron":{"windowOptions":{},"showWindowEarly":true,"splashScreenOptions":{},"uriScheme":"arduino-ide"},"defaultLocale":"","validatePreferencesSchema":false,"reloadOnReconnect":true,"uriScheme":"theia","preferences":{"window.title":"${rootName}${activeEditorShort}${appName}","files.autoSave":"afterDelay","editor.minimap.enabled":false,"editor.tabSize":2,"editor.scrollBeyondLastLine":false,"editor.quickSuggestions":{"other":false,"comments":false,"strings":false},"editor.maxTokenizationLineLength":500,"editor.bracketPairColorization.enabled":false,"breadcrumbs.enabled":false,"workbench.tree.renderIndentGuides":"none","explorer.compactFolders":false},"appVersion":"2.3.7","cliVersion":"1.3.1","buildDate":"2025-12-17T16:01:58.874Z"}
Starting backend process. PID: 793194
[793150:0603/164942.996497:ERROR:platform_font_skia.cc(256)] Could not find any font: Sans, sans. Falling back to the default
Showing main window early
Using browser-only version of superagent in non-browser environment
Configuration directory URI: 'file:///home/gebi/.arduinoIDE'
Configuring to accept webviews on '^.+\.webview\..+$' hostname.
2026-06-03T16:49:43.804Z root WARN Backend u.initialize took longer than the expected maximum 50 milliseconds: 60.6 ms [Finished 0.855 s after backend start]
2026-06-03T16:49:43.804Z root WARN Backend Object.initialize took longer than the expected maximum 50 milliseconds: 57.3 ms [Finished 0.855 s after backend start]
2026-06-03T16:49:43.804Z root INFO Backend a.initialize: 1.5 ms [Finished 0.855 s after backend start]
2026-06-03T16:49:43.804Z root INFO Backend a.initialize: 1.1 ms [Finished 0.855 s after backend start]
2026-06-03T16:49:43.804Z root INFO Backend u.initialize: 1.6 ms [Finished 0.856 s after backend start]
2026-06-03T16:49:43.807Z root WARN Backend l.initialize took longer than the expected maximum 50 milliseconds: 59.3 ms [Finished 0.857 s after backend start]
2026-06-03T16:49:43.817Z root INFO configured all backend app contributions
2026-06-03T16:49:43.818Z root INFO Backend l.onStart: 1.6 ms [Finished 0.871 s after backend start]
2026-06-03T16:49:43.818Z root INFO Backend d.onStart: 0.1 ms [Finished 0.871 s after backend start]
2026-06-03T16:49:43.819Z root INFO Backend a.onStart: 0.4 ms [Finished 0.872 s after backend start]
2026-06-03T16:49:43.819Z config INFO >>> Initializing CLI configuration...
2026-06-03T16:49:43.819Z root INFO Backend x.onStart: 0.4 ms [Finished 0.872 s after backend start]
2026-06-03T16:49:43.819Z config INFO Loading CLI configuration from /home/gebi/.arduinoIDE/arduino-cli.yaml...
2026-06-03T16:49:43.820Z daemon INFO Starting daemon from /nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/resources/arduino-cli...
2026-06-03T16:49:43.820Z root INFO Backend w.onStart: 0.5 ms [Finished 0.873 s after backend start]
2026-06-03T16:49:43.820Z discovery-log INFO start
2026-06-03T16:49:43.820Z discovery-log INFO start new deferred
2026-06-03T16:49:43.820Z root INFO Backend v.onStart: 0.3 ms [Finished 0.873 s after backend start]
2026-06-03T16:49:43.820Z root INFO Backend a.onStart: 0.1 ms [Finished 0.873 s after backend start]
2026-06-03T16:49:43.824Z root INFO Theia app listening on http://127.0.0.1:34431.
2026-06-03T16:49:43.824Z root INFO Finished starting backend application: 4.6 ms [Finished 0.878 s after backend start]
Error: node-loader:
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at 95585 (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1529793)
    at __webpack_require__ (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1985395)
    at o._init (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1319333)
    at o.onDidChangeKeyboardLayout (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1319683)
    at t.onDidChangeKeyboardLayout (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:5:1320061)
    at a.onStart (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:205197)
    at A.startContributions (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1599599)
    at Object.handler (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:1217741)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
2026-06-03T16:49:43.840Z config INFO Loaded CLI configuration: {"board_manager":{"additional_urls":[]},"build_cache":{"compilations_before_purge":10,"ttl":"720h0m0s"},"daemon":{"port":"50051"},"directories":{"data":"/home/gebi/.arduino15","downloads":"/home/gebi/.arduino15/staging","user":"/home/gebi/Arduino"},"library":{"enable_unsafe_install":false},"logging":{"file":"","format":"text","level":"info"},"metrics":{"addr":":9090","enabled":true},"output":{"no_color":false},"sketch":{"always_export_binaries":false},"updater":{"enable_notification":true}}
2026-06-03T16:49:43.840Z config INFO 'directories.data' and 'directories.user' are set in the CLI configuration model.
2026-06-03T16:49:43.840Z config INFO Loaded the CLI configuration.
2026-06-03T16:49:43.855Z daemon INFO time="2026-06-03T16:49:43Z" level=info msg="arduino-cli version 1.3.1"
time="2026-06-03T16:49:43Z" level=info msg="Using config file: /home/gebi/.arduinoIDE/arduino-cli.yaml"
time="2026-06-03T16:49:43Z" level=info msg="Executing `arduino-cli daemon`"
Daemon is now listening on 127.0.0.1:42749
{"IP":"127.0.0.1","Port":"42749"}
2026-06-03T16:49:43.855Z daemon INFO Daemon is running.
2026-06-03T16:49:43.855Z config INFO Mapped the CLI configuration: {"dataDirUri":"file:///home/gebi/.arduino15","sketchDirUri":"file:///home/gebi/Arduino","additionalUrls":[],"network":"none","locale":"en"}
2026-06-03T16:49:43.855Z config INFO Validating the CLI configuration...
2026-06-03T16:49:43.865Z config INFO The CLI config is valid.
2026-06-03T16:49:43.865Z config INFO <<< Initialized the CLI configuration.
2026-06-03T16:49:43.897Z daemon INFO time="2026-06-03T16:49:43Z" level=info msg="Checking signature" index=/home/gebi/.arduino15/package_index.json signatureFile=/home/gebi/.arduino15/package_index.json.sig trusted=true
time="2026-06-03T16:49:43Z" level=info msg="Loading hardware from: /home/gebi/.arduino15/packages"
time="2026-06-03T16:49:43Z" level=info msg="Loading package builtin from: /home/gebi/.arduino15/packages/builtin"
time="2026-06-03T16:49:43Z" level=info msg="Checking existence of 'tools' path: /home/gebi/.arduino15/packages/builtin/tools"
time="2026-06-03T16:49:43Z" level=info msg="Loading tools from dir: /home/gebi/.arduino15/packages/builtin/tools"
time="2026-06-03T16:49:43Z" level=info msg="Loaded tool" tool="builtin:ctags@5.8-arduino11"
time="2026-06-03T16:49:43Z" level=info msg="Loaded tool" tool="builtin:dfu-discovery@0.1.2"
2026-06-03T16:49:43.897Z daemon INFO time="2026-06-03T16:49:43Z" level=info msg="Loaded tool" tool="builtin:mdns-discovery@1.0.9"
time="2026-06-03T16:49:43Z" level=info msg="Loaded tool" tool="builtin:serial-discovery@1.4.0"
time="2026-06-03T16:49:43Z" level=info msg="Loaded tool" tool="builtin:serial-monitor@0.13.0"
2026-06-03T16:49:43.901Z daemon INFO time="2026-06-03T16:49:43Z" level=info msg="Loading libraries index file" index=/home/gebi/.arduino15/library_index.json
2026-06-03T16:49:43.909Z root INFO Resolve plugins list: 87.7 ms [Finished 0.963 s after backend start]
2026-06-03T16:49:44.204Z daemon INFO time="2026-06-03T16:49:44Z" level=info msg="Adding libraries dir" dir=/home/gebi/.arduino15/libraries isSingleLibrary=false location=ide
time="2026-06-03T16:49:44Z" level=info msg="Adding libraries dir" dir=/home/gebi/Arduino/libraries isSingleLibrary=false location=user
2026-06-03T16:49:44.210Z discovery-log INFO start resolved watching
2026-06-03T16:49:44.489Z root INFO Deploy plugins list: 668.0 ms [Finished 1.543 s after backend start]
2026-06-03T16:49:44.874Z root INFO creating connection for 1
2026-06-03T16:49:46.461Z root WARN Frontend a.configure took longer than the expected maximum 100 milliseconds: 120.4 ms [Finished 2.617 s after frontend start]
2026-06-03T16:49:46.517Z root ERROR Error: node-loader:
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at 95585 (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:6460153)
    at __webpack_require__ (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:7025518)
    at r._init (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531051)
    at r.getCurrentKeyboardLayout (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531250)
    at t.getCurrentKeyboardLayout (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531657)
    at s.getNativeLayoutSync (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826712)
    at s.getNativeLayout (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826653)
    at u.onRequest (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934963)
    at c.requestHandler (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934782)
    at c.handleRequest (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:521693)
2026-06-03T16:49:46.517Z root ERROR TypeError: Cannot read properties of null (reading 'getKeyMap')
    at r.getKeyMap (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531136)
    at t.getKeyMap (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4531717)
    at s.getNativeLayoutSync (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826749)
    at s.getNativeLayout (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:1826653)
    at u.onRequest (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934963)
    at c.requestHandler (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:4934782)
    at c.handleRequest (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:521693)
    at c.handleMessage (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:519595)
    at /nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/main.js:2:6411167
2026-06-03T16:49:46.518Z root WARN A command editor.action.toggleStickyScroll is already registered.
Opening channel for service path '/services/electron-window'.
Opening channel for service path '/services/ide-updater'.
2026-06-03T16:49:46.648Z root WARN Frontend keybindings.onStart took longer than the expected maximum 100 milliseconds: 109.8 ms [Finished 2.788 s after frontend start]
2026-06-03T16:49:46.789Z root INFO Start frontend contributions: 578.3 ms [Finished 2.918 s after frontend start]
2026-06-03T16:49:46.789Z root INFO Changed application state from 'init' to 'started_contributions'.
2026-06-03T16:49:46.809Z root INFO Changed application state from 'started_contributions' to 'attached_shell'.
2026-06-03T16:49:46.809Z root INFO >>> Restoring the layout state...
2026-06-03T16:49:46.888Z root INFO [e5e70417-c869-4c14-8104-442778685a2a] Waiting for backend deployment: 144.4 ms [Finished 3.043 s after frontend start]
2026-06-03T16:49:47.974Z root INFO [hosted-plugin: 793288] PLUGIN_HOST(793288) starting instance
[Object: null prototype] {}
2026-06-03T16:49:48.794Z root INFO [e5e70417-c869-4c14-8104-442778685a2a] Sync of 23 plugins: 1913.4 ms [Finished 4.957 s after frontend start]
2026-06-03T16:49:48.807Z root INFO <<< Nothing to restore.
2026-06-03T16:49:48.904Z root INFO Initialize the workbench layout: 2035.4 ms [Finished 5.006 s after frontend start]
2026-06-03T16:49:48.905Z root INFO Changed application state from 'attached_shell' to 'initialized_layout'.
2026-06-03T16:49:48.906Z root INFO [e5e70417-c869-4c14-8104-442778685a2a] Loading plugin contributions
2026-06-03T16:49:48.906Z root INFO [e5e70417-c869-4c14-8104-442778685a2a] Load contributions of 23 plugins: 49.9 ms [Finished 5.064 s after frontend start]
2026-06-03T16:49:48.981Z root WARN 'cpp' language is remapped from 'source.cpp.embedded.macro' to 'source.cpp' scope
2026-06-03T16:49:48.981Z root WARN a registered grammar configuration for 'cpp' language is overridden
2026-06-03T16:49:49.447Z root INFO socked closed
2026-06-03T16:49:49.447Z root INFO closing connection for 1
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/localization-server'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/os'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/commands'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/keyboard'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/logger'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/messageService'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/ChannelCloseService'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/remote-filesystem'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/envs'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/authentication-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/sketches-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/config-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/workspace'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/notification-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/arduino-daemon'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/stopwatch'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/application'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/i18n'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/quickInput'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/debug'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/shell-terminal'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/quickPick'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/task'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/search'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/hostedPlugin'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/plugin-ext'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/plugin-paths'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/cli-preferences'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/boards-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/response-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/file-system-ext'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/core-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/example-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/library-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/executable-service'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/arduino-firmware-uploader'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/formatter'.
2026-06-03T16:49:49.447Z root INFO Closing channel on service path '/services/search-in-workspace'.
2026-06-03T16:49:49.454Z root ERROR Uncaught Exception:  Error: spawn ps ENOENT
2026-06-03T16:49:49.454Z root ERROR Error: spawn ps ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:286:19)
    at onErrorNT (node:internal/child_process:484:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:82:21)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s.send (node:electron/js2c/browser_init:2:88846)
    at _.send (node:electron/js2c/browser_init:2:73458)
    at e.sendWindowEvent (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:206213)
    at BrowserWindow.<anonymous> (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1592112)
    at BrowserWindow.emit (node:events:531:35)



Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s.send (node:electron/js2c/browser_init:2:88846)
    at _.send (node:electron/js2c/browser_init:2:73458)
    at e.sendWindowEvent (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:2:206213)
    at BrowserWindow.<anonymous> (/nix/store/zyp09gha3ylbr6drij4qna9zsd7q79rn-arduino-ide-2.3.7-extracted/resources/app/lib/backend/electron-main.js:8:1592112)
    at BrowserWindow.emit (node:events:531:35)
isTempSketch: true. Input was /tmp/.arduinoIDE-unsaved202653-793194-mattaz.e7nj/sketch_jun3a
Ignored marking workspace as a closed sketch. The sketch was detected as temporary. Workspace URI: file:///tmp/.arduinoIDE-unsaved202653-793194-mattaz.e7nj/sketch_jun3a.
Closing channel on service path '/services/electron-window'.
Closing channel on service path '/services/ide-updater'.
Stored workspaces roots:
No sketches were scheduled for deletion.
nixGLIntel nix run nixpkgs#arduino-ide -- --add-flags "--no-sandbox"  7,49s user 0,92s system 7% cpu 1:52,23 total
```
