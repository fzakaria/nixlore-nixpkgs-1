From: "TymanWasTaken" <TymanWasTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_yaak_2025.1.2_=E2=86=92_2025.4.0?=
Date: Mon, 14 Jul 2025 19:17:13 +0000
Message-ID: <420347.c3070686365@nixpkgs.nixlore.dev>
In-Reply-To: <420347@nixpkgs.nixlore.dev>
References: <420347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420347#issuecomment-3070686365
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dibenzepin running it through CLI doesn't give any obvious problems, but here are the logs when I `nix shell nixpkgs#yaak` and then `yaak-app`. I Just opened the app, opened inspect element to check for any errors (nothing of note) and closed it via Alt+F4.

Yaak Logs
```
[2025-07-14][19:13:47][INFO][zbus::connection::handshake::common] write_command; command=Auth(Some(External), Some([49, 48, 48, 48]))
[2025-07-14][19:13:47][INFO][zbus::connection::handshake::common] write_commands; commands=[Auth(Some(External), Some([49, 48, 48, 48]))] extra_bytes=None
[2025-07-14][19:13:47][INFO][zbus::connection::handshake::common] read_commands; n_commands=1
[2025-07-14][19:13:47][INFO][zbus::connection::handshake::common] write_commands; commands=[NegotiateUnixFD, Begin] extra_bytes=Some([108, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 109, 0, 0, 0, 1, 1, 111, 0, 21, 0, 0, 0, 47, 111, 114, 103, 47, 102, 114, 101, 101, 100, 101, 115, 107, 116, 111, 112, 47, 68, 66, 117, 115, 0, 0, 0, 2, 1, 115, 0, 20, 0, 0, 0, 111, 114, 103, 46, 102, 114, 101, 101, 100, 101, 115, 107, 116, 111, 112, 46, 68, 66, 117, 115, 0, 0, 0, 0, 3, 1, 115, 0, 5, 0, 0, 0, 72, 101, 108, 108, 111, 0, 0, 0, 6, 1, 115, 0, 20, 0, 0, 0, 111, 114, 103, 46, 102, 114, 101, 101, 100, 101, 115, 107, 116, 111, 112, 46, 68, 66, 117, 115, 0, 0, 0, 0])
[2025-07-14][19:13:47][INFO][zbus::connection::handshake::client] receive_secondary_responses; expected_n_responses=1
[2025-07-14][19:13:47][INFO][zbus::connection::handshake::common] read_commands; n_commands=1
[2025-07-14][19:13:47][INFO][zbus::connection] start_object_server; started_event=Some(Event { listeners_notified: 0, listeners_total: 1 })
[2025-07-14][19:13:47][INFO][zbus::connection] {}; obj_server_task_name="ObjectServer task"
[2025-07-14][19:13:47][INFO][yaak_models::plugin] Connecting to database at "/home/ty/.local/share/app.yaak.desktop/db.sqlite"
[2025-07-14][19:13:47][INFO][yaak_models::plugin] Running database migrations from: /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/migrations
[2025-07-14][19:13:47][INFO][yaak_models::plugin] Database migrations complete
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Starting plugin server on [::1]:37221
[2025-07-14][19:13:47][INFO][yaak_plugins::nodejs] Starting plugin runtime main=/nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugin-runtime/index.cjs
[2025-07-14][19:13:47][INFO][yaak_plugins::nodejs] Spawned plugin runtime
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Waiting for plugins to initialize
[2025-07-14][19:13:47][INFO][yaak_plugins::server_ws] New plugin runtime websocket connection: [::1]:48322
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Plugin runtime client connected!
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Loading bundled plugins from "/nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins"
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-basic
Plugin runtime connected to websocket
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-basic
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-basic", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-bearer
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-bearer
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-bearer", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-jwt
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-jwt
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-jwt", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-oauth2
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-oauth2
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/auth-oauth2", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/exporter-curl
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/exporter-curl
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/exporter-curl", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/filter-jsonpath
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/filter-jsonpath
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/filter-jsonpath", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/filter-xpath
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/filter-xpath
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/filter-xpath", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-curl
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-curl
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-curl", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-insomnia
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-insomnia
[2025-07-14][19:13:47][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-insomnia", version: "0.0.1" }
[2025-07-14][19:13:47][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-openapi
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-openapi
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-openapi", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-postman
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-postman
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-postman", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-yaak
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-yaak
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/importer-yaak", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-file
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-file
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-file", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-fs
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-fs
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-fs", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-hash
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-hash
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-hash", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-prompt
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-prompt
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-prompt", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-request
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-request
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-request", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Adding plugin by dir /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-response
Created plugin worker for  /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-response
[2025-07-14][19:13:48][INFO][yaak_plugins::plugin_handle] BOOTED PLUGIN BootResponse { name: "@yaakapp/template-function-response", version: "0.0.1" }
[2025-07-14][19:13:48][INFO][yaak_plugins::manager] Initialized all plugins:
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-basic
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-bearer
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-jwt
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/auth-oauth2
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/exporter-curl
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/filter-jsonpath
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/filter-xpath
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-curl
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-insomnia
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-openapi
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-postman
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/importer-yaak
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-file
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-fs
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-hash
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-prompt
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-request
  - /nix/store/j42q414mhz1ls0gbz1shgcsw1glsjjxb-yaak-2025.1.2/lib/yaak/vendored/plugins/template-function-response
[2025-07-14][19:13:48][INFO][tauri_app_lib::window] Create new window label=main_0
[2025-07-14][19:13:48][INFO][tauri_app_lib::updates] Checking for updates mode=stable

(yaak-app:10138): GLib-GIO-CRITICAL **: 13:13:51.759: g_settings_schema_source_lookup: assertion 'source != NULL' failed
VM 0x7f571d406000 on pid 10192 received NeedDebuggerBreak trap
[2025-07-14][19:14:30][INFO][yaak_plugins] Exiting plugin runtime due to app exit
[2025-07-14][19:14:30][INFO][yaak_plugins::nodejs] Killing plugin runtime
[2025-07-14][19:14:30][INFO][yaak_plugins::nodejs] Killed plugin runtime
[2025-07-14][19:14:30][WARN][yaak_plugins::server_ws] Websocket error Protocol(ResetWithoutClosingHandshake)
[2025-07-14][19:14:30][INFO][yaak_plugins::manager] Plugin runtime client disconnected! TODO: Handle this case

```
