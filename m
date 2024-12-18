From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flaky test: python311Packages.websockets
Date: Wed, 18 Dec 2024 18:58:01 +0000
Message-ID: <366256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366256
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build `python311Packages.websockets` on staging-next (probably the same applies to master)

## Build log

Build Log
```
======================================================================
ERROR: test_writing_in_recv_events_fails (tests.sync.test_connection.ClientConnectionTests.test_writing_in_recv_events_fails)
Error when responding to incoming frames is correctly reported.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/sync/test_connection.py", line 752, in test_writing_in_recv_events_fails
    self.remote_connection.ping()
  File "/nix/store/r0bm1j0gdr1mvn3p448cq024n8wj7fn3-python3.11-websockets-13.1/lib/python3.11/site-packages/websockets/sync/connection.py", line 468, in ping
    with self.send_context():
  File "/nix/store/j9zafh1vs8n3dkdyjjq4b9z1q8qxins0-python3-3.11.11/lib/python3.11/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/r0bm1j0gdr1mvn3p448cq024n8wj7fn3-python3.11-websockets-13.1/lib/python3.11/site-packages/websockets/sync/connection.py", line 745, in send_context
    raise self.protocol.close_exc from original_exc
websockets.exceptions.ConnectionClosedError: no close frame received or sent

----------------------------------------------------------------------
```
Other parts not relevant.

## Additional context

Build only fails sometimes. Probably depends on load of builder machine.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`

## Notify maintainers

@fabaff

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366256
