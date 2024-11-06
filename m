From: "axeltlarsson" <axeltlarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbt 1.8.8 runtime TypeError: MessageToJson() got an unexpected keyword argument 'including_default_value_fields'
Date: Wed, 06 Nov 2024 12:12:18 +0000
Message-ID: <354000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354000
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

dbt 1.8.8 fails to run `dbt parse`, `dbt compile` due to `TypeError: MessageToJson() got an unexpected keyword argument 'including_default_value_fields'`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a dbt project
2. Run `dbt compile`

### Expected behavior

`dbt compile` to sucessfully run and not throw TypeError.

### Additional context

Using `pkgs.dbt.withAdapters (adapters: [ adapters.dbt-postgres ])`.

Error log
12:06:26  Running with dbt=1.8.8
12:06:26  Registered adapter: postgres=1.8.2
12:06:27  Found 176 models, 7 data tests, 1 operation, 424 macros
12:06:27
12:06:27  Concurrency: 10 threads (target='local')
12:06:27
Traceback (most recent call last):
  File "/nix/store/4wf4yfplmmb7j1s068cw5a0hk7c5if0d-python3.12-dbt-core-1.8.8/bin/.dbt-wrapped", line 9, in <module>
    sys.exit(cli())
             ^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/click/core.py", line 1157, in __call__
    return self.main(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/click/core.py", line 1078, in main
    rv = self.invoke(ctx)
         ^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/click/core.py", line 1688, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/click/core.py", line 1434, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/click/core.py", line 783, in invoke
    return __callback(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/click/decorators.py", line 33, in new_func
    return f(get_current_context(), *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/dbt/cli/main.py", line 148, in wrapper
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/dbt/cli/requires.py", line 156, in wrapper
    fire_event(
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/dbt_common/events/functions.py", line 139, in fire_event
    get_event_manager().fire_event(e, level=level)
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/dbt_common/events/event_manager.py", line 15, in fire_event
    msg = msg_from_base_event(e, level=level)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/dbt_common/events/base_types.py", line 139, in msg_from_base_event
    "msg": event.message(),
           ^^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/dbt/events/types.py", line 1990, in message
    return f"Resource report: {self.to_json()}"
                               ^^^^^^^^^^^^^^
  File "/nix/store/w8989dawwqpwh6z7klq76vxghhf3vmmg-python3-3.12.7-env/lib/python3.12/site-packages/dbt_common/events/base_types.py", line 98, in to_json
    return MessageToJson(
           ^^^^^^^^^^^^^^
TypeError: MessageToJson() got an unexpected keyword argument 'including_default_value_fields'

### Notify maintainers

@tjni
@mausch

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - channels(axel): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354000
