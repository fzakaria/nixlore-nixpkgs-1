From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cant boot with ipu6
Date: Wed, 11 Dec 2024 13:18:23 +0000
Message-ID: <364221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364221
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Laptop freezes just before login screen at boot time.

## Steps To Reproduce

Just boot with kernel 6.12.3 or 6.11.11 on laptop Thinkpad X1 Carbon (Intel cpu 12th gen)

## Expected behavior

To continue with the login screen at boot time.

## Additional context

journalctl -b -1: https://gist.github.com/matejc/4b651257ebf42efb3a667ab46c2e9490

After inspecting journal, I blacklisted ipu6 kernel modules (check below in workaround section).

## Workaround

Add to configuration.nix:

```
hardware.ipu6.enable = false;  # explicitly disable
boot.blacklistedKernelModules = [ "intel_ipu6" "intel_ipu6_isys" "intel_ipu6_isys.isys" ];  # not sure if all of them are required
```


---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364221
