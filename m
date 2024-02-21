From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polling_condition argument seconds_interval is not passed down into retry mechanism
Date: Wed, 21 Feb 2024 10:44:12 +0000
Message-ID: <290405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290405
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the nixos test driver there is an attribute available to continuously poll a set of condition parallel to a block of imperative test code.
When calling `<polling_condition_fn>.wait()`, `<polling_condition_fn>` function is **executed every second.** This is not expected behaviour according to API contract and documentation.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create test case with generic machine machine configuration bound to node attribute `machine`
2. Append to testScript
```python
@polling_condition(seconds_interval=5)
def do_poll():
   machine.fail("ping -c 1 127.0.0.1", timeout=1)

do_poll().wait(timeout=60)
```
3. Run test (test will fail after 60 seconds, as designed)

### Expected behavior
The do_poll method is run every 5 seconds, as instructed by the argument `seconds_interval` of function attribute `polling_condition`.

### Additional context
Poll.wait() calls into machine.py#retry(). The retry function has statement `time.sleep(1)`.

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/lib/test-driver/test_driver/driver.py#L255-L255

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/lib/test-driver/test_driver/machine.py#L123-L123

### Notify maintainers
No maintainers hardcoded for the nixos test-driver package. Pinging @Synthetica9 because of git blame result on function Poll.wait()

### Metadata
Flake, lib from input `github:NixOS/nixpkgs/nixos-23.11`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.11 (Tapir), 23.11.20230828.48516a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/9y932x095yqpr33blix323r3ybn75c27-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290405
