From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s0ix-selftest-tool: package dependencies aren't installed or present
Date: Fri, 28 Feb 2025 18:24:56 +0000
Message-ID: <385861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385861
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have tried installing `s0ix-selftest-tool` via `environment.systemPackages` as well as running it via `nix-shell`. In both cases the script doesn't work because it can't find its [dependencies](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/s0/s0ix-selftest-tool/package.nix#L22).

### Steps to reproduce

* nix-shell -p s0ix-selftest-tool
* sudo s0ix-selftest-tool -s
* sudo s0ix-selftest-tool -r on

### Expected behaviour

The script works due to dependencies being present

### Screenshots

_No response_

### Relevant log output

```console
$ nix-shell -p s0ix-selftest-tool

[nix-shell:~]$ sudo s0ix-selftest-tool -s

---Check S2idle path S0ix Residency---:

The system OS Kernel version is:
Linux host 6.12.16 #1-NixOS SMP PREEMPT_DYNAMIC Fri Feb 21 13:01:47 UTC 2025 x86_64 GNU/Linux

---Check whether your system supports S0ix or not---:
The acpidump tool is needed to check whether low idle S0
capability is enabled on the test platform, please install acpica-tools
or check if the acpidump command execution failed.

-----

[nix-shell:~]$ sudo s0ix-selftest-tool -r on

---Check Runtime PC10 Residency during Screen ON---:

The system OS Kernel version is:
Linux host 6.12.16 #1-NixOS SMP PREEMPT_DYNAMIC Fri Feb 21 13:01:47 UTC 2025 x86_64 GNU/Linux

Please install powertop tool.

grep: /sys/kernel/debug/dri/0/i915_dmc_info: No such file or directory
grep: /sys/kernel/debug/dri/0/i915_dmc_info: No such file or directory

The system will keep idle for 40 seconds then check runtime PC10 state:

grep: /sys/kernel/debug/dri/0/i915_dmc_info: No such file or directory
grep: /sys/kernel/debug/dri/0/i915_dmc_info: No such file or directory
cat: /sys/kernel/debug/dri/0/i915_dmc_info: No such file or directory
/nix/store/wssjlwrbwhp7vl115s452wcskxzwhnha-s0ix-selftest-tool-0-unstable-2024-09-22/bin/.s0ix-selftest-tool-wrapped: line 289: bc: command not found
/nix/store/wssjlwrbwhp7vl115s452wcskxzwhnha-s0ix-selftest-tool-0-unstable-2024-09-22/bin/.s0ix-selftest-tool-wrapped: line 290: bc: command not found

The CPU runtime PC10 residency when screen ON: %
The CPU runtime PC8 residency when screen ON: %


Turbostat log:
/nix/store/wssjlwrbwhp7vl115s452wcskxzwhnha-s0ix-selftest-tool-0-unstable-2024-09-22/bin/.s0ix-selftest-tool-wrapped: line 291: turbostat: command not found


Your system installed turbostat tool does not support this test platform.
please try to get the latest version turbostat tool.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05beta759373.5135c5949198`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@adamcstephens 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385861
