From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] nixos/mautrix: document hardening upgrade requirements
Date: Fri, 11 Dec 2026 22:12:59 +0000
Message-ID: <601053.patch.7efd560f0df2@nixpkgs.nixlore.dev>
In-Reply-To: <601053@nixpkgs.nixlore.dev>
References: <601053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601053/commits/7efd560f0df24ea82cad689c36f1d0666cb8ff5b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (GPT-6.1 Sol)
Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../manual/release-notes/rl-2705.section.md   | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c264f81884e9..d6e47c03e6e7 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -44,14 +44,30 @@
   (`$VAR`, `${VAR}`, `$$` escaping, `json::` values, and
   `MAUTRIX_<BRIDGE>_BRIDGE_LOGIN_SHARED_SECRET` / `MAUTRIX_BRIDGE_LOGIN_SHARED_SECRET`).
   - `environmentFile` is deprecated in favor of `environmentFiles` (existing configs continue to work with a warning).
+    These files are loaded only by the registration service unless you opt into the Go bridge's native environment overrides with `settings.env_config_prefix`. The daemon still receives substituted settings through its runtime configuration file. Move any unrelated daemon environment variables to the daemon's systemd configuration.
+  - An explicit `settings.bridge.permissions` replaces the module's default permissions. If you previously added individual users or domains and also want relay access for everyone else, include `"*" = "relay";` explicitly.
   - Secret substitution now fails if a referenced `$VAR` or `${VAR}` environment variable is unset (previously `envsubst` replaced unset variables with an empty string), and `$$` now expands to a literal `$`.
+    Substitution applies to string values, not attribute names: replace any variables in keys (such as a homeserver domain in a permissions map) with their actual names. Only `json::` in the configuration template requests JSON parsing; a secret that starts with those characters remains a string.
   - Registrations now live under `/var/lib/mautrix-registrations/<service>/`. Local Synapse registration follows the new path automatically. If you copy registrations to another homeserver, update your source path to the bridge's `registrationFile`. The registration service imports existing tokens and the sender localpart on first start. Include the new directory in backups.
   - Synapse gets read access to the registration rather than membership in the bridge's data group. Bridge services run with `UMask = "0077"` for new files; permissions on existing databases are unchanged. Registrations default to `rate_limited = false`, configurable via `rateLimited`.
-  - The default advertised appservice address uses a loopback IP instead of `localhost` for the default listeners. Meta now binds `127.0.0.1` instead of `localhost`. Telegram now listens on `127.0.0.1:29317` instead of `0.0.0.0:8080`; update reverse proxies or override the listener if the homeserver runs on another host.
-  - For `services.mautrix-signal` and `services.mautrix-whatsapp`, `settings.homeserver.address` no longer defaults to `http://localhost:8448`; it is auto-detected from a local Synapse or Conduit service and must otherwise be set explicitly.
-  - For `services.mautrix-signal`, SQLite databases now use `sqlite3-fk-wal` by default (enabling WAL mode and foreign key enforcement).
-  - For `services.mautrix-meta`, each instance now runs with its own group (`mautrix-meta-<name>`) instead of the shared `mautrix-meta` group, and `dataDir` now defaults to an absolute path (`/var/lib/mautrix-meta-<name>`, with relative paths deprecated).
-  - Before enabling `services.mautrix-telegram` with an existing Python bridge database, migrate it with an intermediate Go release. The packaged Go bridge (26.11) cannot migrate it directly. Update the old Python settings (`telegram`, `bridge.relaybot`, and string `appservice.database`) to the Go schema. See [Migrate from the Python bridge](#module-services-mautrix-telegram-migrate) for the setup and migration steps.
+  - All five bridges now bind `127.0.0.1` by default. Discord, Signal and WhatsApp previously listened on wildcard addresses; Telegram also changes port from `8080` to `29317`. If the homeserver or reverse proxy is on another host, explicitly set `settings.appservice.hostname` to a reachable interface and `settings.appservice.address` to the URL the homeserver should use.
+  - For `services.mautrix-signal` and `services.mautrix-whatsapp`, `settings.homeserver.address` no longer defaults to `http://localhost:8448`. The modules detect a local Conduit address or a single loopback HTTP client endpoint on a workerless Synapse. For worker deployments, TLS-only or UNIX-socket-only listeners, or multiple candidate endpoints, set the homeserver client API URL explicitly.
+  - For `services.mautrix-signal`, the default database type is now spelled `sqlite3-fk-wal`. The packaged bridge already normalized `sqlite3` to this value; no database conversion is needed for this change.
+  - If you set a custom `dataDir`, provision a dedicated directory owned by the bridge user before starting the service. The module creates only the default state directory; it no longer changes ownership or permissions of a custom path. Do not share or nest data directories between bridges.
+
+- **Before upgrading an encrypted Mautrix-Meta instance**, configure its existing
+  `settings.encryption.pickle_key`. If the instance used the old module default,
+  that value is `mautrix.bridge.e2ee`. New instances need their own persistent
+  key. See the [Mautrix-Meta module](#module-services-mautrix-meta).
+  Each instance now runs with its own group (`mautrix-meta-<name>`) instead of
+  the shared `mautrix-meta` group. `dataDir` now defaults to an absolute path
+  (`/var/lib/mautrix-meta-<name>`); relative paths are deprecated.
+
+- **Before upgrading the Python Mautrix-Telegram bridge**, migrate its database
+  with an intermediate Go release. The packaged Go bridge (26.11) cannot
+  migrate the Python database directly. Update the settings to the Go schema
+  and archive the old `config.json` only after verifying the migration. See
+  [Migrate from the Python bridge](#module-services-mautrix-telegram-migrate).
 
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
