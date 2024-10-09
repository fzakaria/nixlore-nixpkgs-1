From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open-Webui: Failed to initialize the database connection: unable to open database file
Date: Wed, 09 Oct 2024 11:55:43 +0000
Message-ID: <347469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347469
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to get Open-WebUI to run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use following syntax to add open-webui to configuration.nix:
```
    # Enable Open WebUI
    services.open-webui = {
        enable = true;
        port = 4242;
        host = "0.0.0.0";
        openFirewall = true;
        environment = {
            DATA_DIR = "/data/open-webui";
            ANONYMIZED_TELEMETRY = "False";
            DO_NOT_TRACK = "True";
            SCARF_NO_ANALYTICS = "True";
            WEBUI_AUTH = "False";
            OLLAMA_API_BASE_URL = "xxxx";
            OLLAMA_BASE_URL = "xxx";
            WEBUI_SECRET_KEY = "/data/open-webui/webui_secret_key";
        };
    };
```
3. Get error:
```
Oct 09 13:49:13 vpn systemd[1]: Started User-friendly WebUI for LLMs.
Oct 09 13:49:26 vpn open-webui[2336]: 2024-10-09 13:49:26.883424401 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:2158 CreateInferencePybindStateModule] Init provider bridge failed.
Oct 09 13:49:31 vpn open-webui[2336]: Failed to initialize the database connection: unable to open database file
Oct 09 13:49:31 vpn open-webui[2336]: /nix/store/493lh182zkwckc7i2yyj5vg8g7dlac98-open-webui-0.3.30/lib/python3.12/site-packages/open_webui
Oct 09 13:49:31 vpn open-webui[2336]: /nix/store/493lh182zkwckc7i2yyj5vg8g7dlac98-open-webui-0.3.30/lib/python3.12/site-packages
Oct 09 13:49:31 vpn open-webui[2336]: /nix/store/493lh182zkwckc7i2yyj5vg8g7dlac98-open-webui-0.3.30/lib/python3.12
Oct 09 13:49:39 vpn open-webui[2336]: ╭───────────────────── Traceback (most recent call last) ──────────────────────╮
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3263 in connect                              │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3260 │   │   │                                                             │
Oct 09 13:49:39 vpn open-webui[2336]: │   3261 │   │   │   self._state.reset()                                       │
Oct 09 13:49:39 vpn open-webui[2336]: │   3262 │   │   │   with __exception_wrapper__:                               │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3263 │   │   │   │   self._state.set_connection(self._connect())           │
Oct 09 13:49:39 vpn open-webui[2336]: │   3264 │   │   │   │   if self.server_version is None:                       │
Oct 09 13:49:39 vpn open-webui[2336]: │   3265 │   │   │   │   │   self._set_server_version(self._state.conn)        │
Oct 09 13:49:39 vpn open-webui[2336]: │   3266 │   │   │   │   self._initialize_connection(self._state.conn)         │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭───────────────────────────── locals ─────────────────────────────╮         │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ reuse_if_open = False                                            │         │
Oct 09 13:49:39 vpn open-webui[2336]: │ │          self = <peewee.SqliteDatabase object at 0x7f4e58827020> │         │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰──────────────────────────────────────────────────────────────────╯         │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3604 in _connect                             │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3601 │   def _connect(self):                                               │
Oct 09 13:49:39 vpn open-webui[2336]: │   3602 │   │   if sqlite3 is None:                                           │
Oct 09 13:49:39 vpn open-webui[2336]: │   3603 │   │   │   raise ImproperlyConfigured('SQLite driver not installed!' │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3604 │   │   conn = sqlite3.connect(self.database, timeout=self._timeout,  │
Oct 09 13:49:39 vpn open-webui[2336]: │   3605 │   │   │   │   │   │   │      isolation_level=None, **self.connect_p │
Oct 09 13:49:39 vpn open-webui[2336]: │   3606 │   │   try:                                                          │
Oct 09 13:49:39 vpn open-webui[2336]: │   3607 │   │   │   self._add_conn_hooks(conn)                                │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭──────────────────────── locals ─────────────────────────╮                  │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ self = <peewee.SqliteDatabase object at 0x7f4e58827020> │                  │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰─────────────────────────────────────────────────────────╯                  │
Oct 09 13:49:39 vpn open-webui[2336]: ╰──────────────────────────────────────────────────────────────────────────────╯
Oct 09 13:49:39 vpn open-webui[2336]: OperationalError: unable to open database file
Oct 09 13:49:39 vpn open-webui[2336]: During handling of the above exception, another exception occurred:
Oct 09 13:49:39 vpn open-webui[2336]: ╭───────────────────── Traceback (most recent call last) ──────────────────────╮
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3321 in execute_sql                          │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3318 │   │   │   __deprecated__('"commit" has been deprecated and is a no- │
Oct 09 13:49:39 vpn open-webui[2336]: │   3319 │   │   logger.debug((sql, params))                                   │
Oct 09 13:49:39 vpn open-webui[2336]: │   3320 │   │   with __exception_wrapper__:                                   │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3321 │   │   │   cursor = self.cursor()                                    │
Oct 09 13:49:39 vpn open-webui[2336]: │   3322 │   │   │   cursor.execute(sql, params or ())                         │
Oct 09 13:49:39 vpn open-webui[2336]: │   3323 │   │   return cursor                                                 │
Oct 09 13:49:39 vpn open-webui[2336]: │   3324                                                                       │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ commit = None                                                            │ │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ params = []                                                              │ │
Oct 09 13:49:39 vpn open-webui[2336]: │ │   self = <peewee.SqliteDatabase object at 0x7f4e58827020>                │ │
Oct 09 13:49:39 vpn open-webui[2336]: │ │    sql = 'CREATE TABLE IF NOT EXISTS "migratehistory" ("id" INTEGER NOT  │ │
Oct 09 13:49:39 vpn open-webui[2336]: │ │          NULL PRIMARY KEY, '+62                                          │ │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3311 in cursor                               │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3308 │   │   │   __deprecated__('"commit" has been deprecated and is a no- │
Oct 09 13:49:39 vpn open-webui[2336]: │   3309 │   │   if self.is_closed():                                          │
Oct 09 13:49:39 vpn open-webui[2336]: │   3310 │   │   │   if self.autoconnect:                                      │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3311 │   │   │   │   self.connect()                                        │
Oct 09 13:49:39 vpn open-webui[2336]: │   3312 │   │   │   else:                                                     │
Oct 09 13:49:39 vpn open-webui[2336]: │   3313 │   │   │   │   raise InterfaceError('Error, database connection not  │
Oct 09 13:49:39 vpn open-webui[2336]: │   3314 │   │   return self._state.conn.cursor()                              │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭──────────────────────────── locals ─────────────────────────────╮          │
Oct 09 13:49:39 vpn open-webui[2336]: │ │       commit = None                                             │          │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ named_cursor = None                                             │          │
Oct 09 13:49:39 vpn open-webui[2336]: │ │         self = <peewee.SqliteDatabase object at 0x7f4e58827020> │          │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰─────────────────────────────────────────────────────────────────╯          │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3262 in connect                              │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3259 │   │   │   │   raise OperationalError('Connection already opened.')  │
Oct 09 13:49:39 vpn open-webui[2336]: │   3260 │   │   │                                                             │
Oct 09 13:49:39 vpn open-webui[2336]: │   3261 │   │   │   self._state.reset()                                       │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3262 │   │   │   with __exception_wrapper__:                               │
Oct 09 13:49:39 vpn open-webui[2336]: │   3263 │   │   │   │   self._state.set_connection(self._connect())           │
Oct 09 13:49:39 vpn open-webui[2336]: │   3264 │   │   │   │   if self.server_version is None:                       │
Oct 09 13:49:39 vpn open-webui[2336]: │   3265 │   │   │   │   │   self._set_server_version(self._state.conn)        │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭───────────────────────────── locals ─────────────────────────────╮         │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ reuse_if_open = False                                            │         │
Oct 09 13:49:39 vpn open-webui[2336]: │ │          self = <peewee.SqliteDatabase object at 0x7f4e58827020> │         │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰──────────────────────────────────────────────────────────────────╯         │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3088 in __exit__                             │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3085 │   │   if exc_type.__name__ in self.exceptions:                      │
Oct 09 13:49:39 vpn open-webui[2336]: │   3086 │   │   │   new_type = self.exceptions[exc_type.__name__]             │
Oct 09 13:49:39 vpn open-webui[2336]: │   3087 │   │   │   exc_args = exc_value.args                                 │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3088 │   │   │   reraise(new_type, new_type(exc_value, *exc_args), traceba │
Oct 09 13:49:39 vpn open-webui[2336]: │   3089                                                                       │
Oct 09 13:49:39 vpn open-webui[2336]: │   3090                                                                       │
Oct 09 13:49:39 vpn open-webui[2336]: │   3091 EXCEPTIONS = {                                                        │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭──────────────────────────── locals ────────────────────────────╮           │
Oct 09 13:49:39 vpn open-webui[2336]: │ │  exc_args = ('unable to open database file',)                  │           │
Oct 09 13:49:39 vpn open-webui[2336]: │ │  exc_type = <class 'sqlite3.OperationalError'>                 │           │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ exc_value = OperationalError('unable to open database file')   │           │
Oct 09 13:49:39 vpn open-webui[2336]: │ │  new_type = <class 'peewee.OperationalError'>                  │           │
Oct 09 13:49:39 vpn open-webui[2336]: │ │      self = <peewee.ExceptionWrapper object at 0x7f4e572e71c0> │           │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ traceback = <traceback object at 0x7f4e566e4280>               │           │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰────────────────────────────────────────────────────────────────╯           │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:196 in reraise                               │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │    193 │   izip_longest = itertools.zip_longest                              │
Oct 09 13:49:39 vpn open-webui[2336]: │    194 │   def reraise(tp, value, tb=None):                                  │
Oct 09 13:49:39 vpn open-webui[2336]: │    195 │   │   if value.__traceback__ is not tb:                             │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱  196 │   │   │   raise value.with_traceback(tb)                            │
Oct 09 13:49:39 vpn open-webui[2336]: │    197 │   │   raise value                                                   │
Oct 09 13:49:39 vpn open-webui[2336]: │    198                                                                       │
Oct 09 13:49:39 vpn open-webui[2336]: │    199 # Other compat issues.                                                │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭───────────────────────── locals ─────────────────────────╮                 │
Oct 09 13:49:39 vpn open-webui[2336]: │ │    tb = <traceback object at 0x7f4e566e4280>             │                 │
Oct 09 13:49:39 vpn open-webui[2336]: │ │    tp = <class 'peewee.OperationalError'>                │                 │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ value = OperationalError('unable to open database file') │                 │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰──────────────────────────────────────────────────────────╯                 │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3263 in connect                              │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3260 │   │   │                                                             │
Oct 09 13:49:39 vpn open-webui[2336]: │   3261 │   │   │   self._state.reset()                                       │
Oct 09 13:49:39 vpn open-webui[2336]: │   3262 │   │   │   with __exception_wrapper__:                               │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3263 │   │   │   │   self._state.set_connection(self._connect())           │
Oct 09 13:49:39 vpn open-webui[2336]: │   3264 │   │   │   │   if self.server_version is None:                       │
Oct 09 13:49:39 vpn open-webui[2336]: │   3265 │   │   │   │   │   self._set_server_version(self._state.conn)        │
Oct 09 13:49:39 vpn open-webui[2336]: │   3266 │   │   │   │   self._initialize_connection(self._state.conn)         │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭───────────────────────────── locals ─────────────────────────────╮         │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ reuse_if_open = False                                            │         │
Oct 09 13:49:39 vpn open-webui[2336]: │ │          self = <peewee.SqliteDatabase object at 0x7f4e58827020> │         │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰──────────────────────────────────────────────────────────────────╯         │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ /nix/store/31c0wh3asbqza4zvc2fi8xmy753crhz8-python3.12-peewee-3.17.6/lib/pyt │
Oct 09 13:49:39 vpn open-webui[2336]: │ hon3.12/site-packages/peewee.py:3604 in _connect                             │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │   3601 │   def _connect(self):                                               │
Oct 09 13:49:39 vpn open-webui[2336]: │   3602 │   │   if sqlite3 is None:                                           │
Oct 09 13:49:39 vpn open-webui[2336]: │   3603 │   │   │   raise ImproperlyConfigured('SQLite driver not installed!' │
Oct 09 13:49:39 vpn open-webui[2336]: │ ❱ 3604 │   │   conn = sqlite3.connect(self.database, timeout=self._timeout,  │
Oct 09 13:49:39 vpn open-webui[2336]: │   3605 │   │   │   │   │   │   │      isolation_level=None, **self.connect_p │
Oct 09 13:49:39 vpn open-webui[2336]: │   3606 │   │   try:                                                          │
Oct 09 13:49:39 vpn open-webui[2336]: │   3607 │   │   │   self._add_conn_hooks(conn)                                │
Oct 09 13:49:39 vpn open-webui[2336]: │                                                                              │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╭──────────────────────── locals ─────────────────────────╮                  │
Oct 09 13:49:39 vpn open-webui[2336]: │ │ self = <peewee.SqliteDatabase object at 0x7f4e58827020> │                  │
Oct 09 13:49:39 vpn open-webui[2336]: │ ╰─────────────────────────────────────────────────────────╯                  │
Oct 09 13:49:39 vpn open-webui[2336]: ╰──────────────────────────────────────────────────────────────────────────────╯
Oct 09 13:49:39 vpn open-webui[2336]: OperationalError: unable to open database file
[.....]
```
### Expected behavior
I would expect it to run,

### Screenshots

### Additional context

### Notify maintainers
@shivaraj-bh

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11pre689866.c31898adf5a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347469
