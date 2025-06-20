From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mailmanPackages.hyperkitty
Date: Fri, 20 Jun 2025 18:38:43 +0000
Message-ID: <418492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418492
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build nixpkgs/master#mailmanPackages.hyperkitty` on aarch64-linux or x86_64-linux

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

(There is no lib.recurseIntoAttrs for mailmanPackages, so no job is generated)

### Link to Hydra build job

_No response_

### Relevant log output
```console
last 25 log lines:
       > .................................<p>This is the replied text.</p>
       > <p>Sent from my Galaxy</p>
       > <div class="quoted-switch"><a href="#">...</a></div><blockquote class="blockquote quoted-text"><p>-------- Original message --------
       > From: A person <person(a)example.com>
       > Date: 6/26/23 16:23 (GMT-05:00)
       > To: mytestlist@example.com
       > Subject: Testing if the quoted reply works with Outlook style.
       > This is the original text <em>*with*</em> some <strong>__markup__</strong>.</p>
       > </blockquote>
       > ..................................................................................................................................................................
       > ======================================================================
       > FAIL: test_help_output (hyperkitty.tests.commands.test_attachments_to_file.CommandTestCase.test_help_output)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/hyperkitty-1.3.12/hyperkitty/tests/commands/test_attachments_to_file.py", line 94, in test_help_output
       >     "HYPERKITTY_ATTACHMENT_FOLDER" in output_value
       >     ...<2 lines>...
       >     and "-v {0,1}, --verbosity {0,1}" in output_value
       > AssertionError
       >
       > ----------------------------------------------------------------------
       > Ran 366 tests in 229.080s
       >
       > FAILED (failures=1, skipped=4, expected failures=2)
       > Destroying test database for alias 'default'...
       For full logs, run 'nix log /nix/store/v9h3gaqbjavil5g2n9175vwvf2hsb1zh-python3.13-hyperkitty-1.3.12.drv'.
```
### Additional context

https://gitlab.com/mailman/hyperkitty/-/issues/528
https://gitlab.com/mailman/hyperkitty/-/merge_requests/657

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250620.5543a54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250620-35c3bfd
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7rdby2zjkcn42ca2051c4a5qzwpq9g6d-lix-2.94.0-dev-pre20250620-35c3bfd/share`
 - nixpkgs: `/nix/store/l42knikxj33d6grpm18gy0vjyk6as557-source`

### Notify maintainers

@alyssais

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418492
