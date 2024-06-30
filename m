From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pass-secret-service: long error when retrieving secrets
Date: Sun, 30 Jun 2024 13:37:56 +0000
Message-ID: <323589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323589
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Retrieving secrets from pass using the package in the title causes a long python error and fails to retrieve the secret.

### Steps To Reproduce
Steps to reproduce the behavior:
1. confirm you have a secret stored by the Secret Service API using something like lssecret
2. with libsecret installed enter: `secret-tool lookup <value> <key>`
3. receive no secret and an error:
```cmd
secret-tool: The service interface raised an error: 'NoneType' object has no attribute 'encode'.
['  File "/nix/store/57r3c4y4fqq03yjrz99r7gjkammpwb61-python3.11-dbus-next-0.2.3/lib/python3.11/site-packages/dbus_next/aio/message_bus.py", line 351, in done\n    result = fut.result()\n             ^^^^^^^^^^^^\n', '  File "/nix/store/vp0rm2ghv61q4xx7qs0mi1i6w12qwx3q-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/interfaces/service.py", line 229, in GetSecrets\n    secrets[item_path] = await session._encode_secret(password)\n                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n', '  File "/nix/store/vp0rm2ghv61q4xx7qs0mi1i6w12qwx3q-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/common/tools.py", line 7, in wraps\n    return await loop.run_in_executor(None, lambda: f(*args, **kwargs))\n           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n', '  File "/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/concurrent/futures/thread.py", line 58, in run\n    result = self.fn(*self.args, **self.kwargs)\n             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n', '  File "/nix/store/vp0rm2ghv61q4xx7qs0mi1i6w12qwx3q-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/common/tools.py", line 7, in <lambda>\n    return await loop.run_in_executor(None, lambda: f(*args, **kwargs))\n                                                    ^^^^^^^^^^^^^^^^^^\n', '  File "/nix/store/vp0rm2ghv61q4xx7qs0mi1i6w12qwx3q-pass-secret-service-unstable-2022-07-18/lib/python3.11/site-packages/pass_secret_service/interfaces/session.py", line 41, in _encode_secret\n    password = password.encode("utf8")\n               ^^^^^^^^^^^^^^^\n']

```
### Expected behavior
It should retreive the secret

### Additional context
Maybe upstream issue, but that is for more knowledgeable people than me to decide

### Notify maintainers

@jluttine @aidalgol
### Metadata
```console
❯  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.11 (Vicuna), 24.11.20240622.a71e967`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/yqy82fn77fy3rv7lpwa9m11w3a2nnqg5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323589
