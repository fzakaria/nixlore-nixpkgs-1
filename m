From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_yaak_2025.1.2_=E2=86=92_2025.4.0?=
Date: Sun, 13 Jul 2025 12:14:24 +0000
Message-ID: <420347.c3067012324@nixpkgs.nixlore.dev>
In-Reply-To: <420347@nixpkgs.nixlore.dev>
References: <420347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420347#issuecomment-3067012324
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: And after some testing I just noticed that the nixpkgs version of yaak is broken on my laptop, it doesn't show any sidebar or top bar, meaning it is just a blank window with some help text. Since the DE titlebar is disabled, you can't press an X to close it either.

@TymanWasTaken that seems kinda(?) close to #392063, what hardware/os are you running?

also what...happens when you try to run the nixpkgs version via the cli? any debug logs? mine looks like (i'm on macos):
```
fum@lumi: Yaak.app/Contents/MacOS🔒 took 11s
✖ ./yaak-app
[2025-07-13][12:12:56][INFO][yaak_models::plugin] Connecting to database at "/Users/fum/Library/Application Support/app.yaak.desktop/db.sqlite"
[2025-07-13][12:12:56][INFO][yaak_models::plugin] Running database migrations from: /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/migrations
[2025-07-13][12:12:56][INFO][yaak_models::plugin] Database migrations complete
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Starting plugin server on 127.0.0.1:65432
[2025-07-13][12:12:56][INFO][yaak_plugins::nodejs] Starting plugin runtime main=/nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugin-runtime/index.cjs
[2025-07-13][12:12:56][INFO][yaak_plugins::nodejs] Spawned plugin runtime
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Waiting for plugins to initialize
[2025-07-13][12:12:56][INFO][yaak_plugins::server_ws] New plugin runtime websocket connection: 127.0.0.1:65433
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Plugin runtime client connected!
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Loading bundled plugins from "/nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins"
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/exporter-curl
Plugin runtime connected to websocket
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/exporter-curl
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/exporter-curl", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/filter-jsonpath
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/filter-jsonpath
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/filter-jsonpath", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-postman
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-postman
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-postman", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-request
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-request
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-request", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-openapi
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-openapi
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-openapi", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-fs
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-fs
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-fs", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-yaak
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-yaak
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-yaak", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-hash
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-hash
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-hash", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-file
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-file
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-file", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-bearer
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-bearer
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-bearer", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-basic
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-basic
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-basic", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-response
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-response
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-response", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-oauth2
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-oauth2
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-oauth2", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-prompt
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-prompt
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-prompt", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-jwt
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-jwt
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-jwt", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-insomnia
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-insomnia
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-insomnia", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/filter-xpath
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/filter-xpath
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/filter-xpath", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-curl
Created plugin worker for  /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-curl
[2025-07-13][12:12:56][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-curl", version: "0.0.1" }
[2025-07-13][12:12:56][INFO][yaak_plugins::manager] Initialized all plugins:
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/exporter-curl
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/filter-jsonpath
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-postman
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-request
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-openapi
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-fs
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-yaak
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-hash
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-file
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-bearer
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-basic
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-response
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-oauth2
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/template-function-prompt
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/auth-jwt
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-insomnia
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/filter-xpath
  - /nix/store/msw822y5r8lzf05jhfzxiq8ly5ssrrjd-yaak-2025.1.2/Applications/Yaak.app/Contents/Resources/vendored/plugins/importer-curl
[2025-07-13][12:12:56][INFO][tauri_app_lib::window] Create new window label=main_0
[2025-07-13][12:12:57][INFO][tauri_app_lib::updates] Checking for updates mode=stable
```
