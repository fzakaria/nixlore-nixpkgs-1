From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?invidious:_error_message_advises_to_set_`services.invidious.dat?= =?utf-8?q?abase.user`_which_doesn=E2=80=99t_exist?=
Date: Wed, 03 Jan 2024 13:19:09 +0000
Message-ID: <278480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278480
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
New version of the invidious module gives an error on old system state versions with the following message:

https://github.com/NixOS/nixpkgs/blob/b0d36bd0a420ecee3bc916c91886caca87c894e9/nixos/modules/services/web-apps/invidious.nix#L154-L159

Config option `services.invidious.database.user` doesn’t seem to exist and doesn’t do anything when set. Manually setting `settings.db.user` gets config to build, but service still doesn’t start with permission error, even after running the suggested reassign command:

```
2024-01-03 13:03:29 UTC [info] check_table: check_table: CREATE TABLE channels
Unhandled exception: permission denied for table channels (PQ::PQError)
```

`invidious` database seems to be correctly owned by the `invidious` user:

```
postgres=# \l
                                   List of databases
   Name    |   Owner   | Encoding |   Collate   |    Ctype    |    Access privileges
-----------+-----------+----------+-------------+-------------+-------------------------
 invidious | invidious | UTF8     | en_US.UTF-8 | en_US.UTF-8 | =Tc/invidious          +
           |           |          |             |             | invidious=CTc/invidious
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable invidious with local database on system state before 24.05:
   ```nix
   services.invidious.enable = true;
   ```
2. See an error message, try to perform suggested fix. Find out that the suggested setting doesn’t exist and use `services.invidious.settings.db.user` instead:
   ```nix
   services.invidious = {
     enable = true;
     settings.db.user = "invidious";
   };
   ```
3. Run `REASSIGN OWNED BY kemal TO invidious;` as suggested by the error message.
4. Try to start `invidious.service`.
5. Observe permission error.

### Expected behavior
Service should successfully start after applying suggested fixes. Error message shouldn’t refer to non-existent options.


### Notify maintainers

@hughobrien @999eagle 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231230.b0d36bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/kxz698yrnad9csyrsf6sb842ryarss7b-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278480
