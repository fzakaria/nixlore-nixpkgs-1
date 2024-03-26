From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos tests: switch_root() with testing.initrdBackdoor doesn't always detect root switch
Date: Tue, 26 Mar 2024 20:54:32 +0000
Message-ID: <299303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299303
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using the initrd backdoor to write tests for a nixos module that installs a systemd stage1 addition; it uses the backdoor to wait for a condition on host alice, and then when that condition occurs, uses `alice.switch_root()` to continue booting into the proper system.

That mostly works, except just now, a test failure happened where switch_root() didn't detect the console output: https://github.com/boinkor-net/hoopsnake/actions/runs/8429427914/job/23083679124#step:5:9113 (my apologies for the several thousand log lines). 

### Steps To Reproduce
If you download those referenced build logs above and run `grep 'vm-test-run-hoopsnake-systemd-initrd-stage1> alice' 4_ci_nix\ _\ nix_test\ _\ nix\ flake\ check\ ..txt` it will show all the logs and console messages; those aren't showing the message "Switching root."

What's more, they're not showing the service "Switch Root" being started either. But the system "alice" does reach `multi-user.target`, as the log messages say.

### Expected behavior

`switch_root()` should always work and be able to detect that it worked.

Further, it should allow setting a timeout or set a timeout itself, to avoid running indefinitely, like the test run above did.

### Additional context

This test run is happening on this change: https://github.com/boinkor-net/hoopsnake/pull/18

Looking at [the source code for `switch_root`](https://github.com/NixOS/nixpkgs/blob/52bff701747f8ede8a0026705d923bb3d8407e49/nixos/lib/test-driver/test_driver/machine.py#L1241-L1255) without much familiarity with the test driver itself, I'd suspect a race condition: Since several log messages are missing (e.g. about starting the root-switching service), I'm wondering if there's a race condition happening with the backdoored system?

### Notify maintainers

@ElvishJerricco 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

(that output isn't too useful; here's the nixpkgs rev I'm running with: 63143ac2c9186be6d9da6035fa22620018c85932)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299303
