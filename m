From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.beziers
Date: Mon, 07 Jul 2025 02:50:21 +0000
Message-ID: <423083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423083
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `sudo nix build 'nixpkgs#python3Packages.beziers' --rebuild --option sandbox false` on macOS 
2. Observe the `test_intersections.IntersectionMethods.test_cubic_cubic` test crash

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
test_cubic_cubic (test_intersections.IntersectionMethods.test_cubic_cubic) ... mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 30] Read-only file system: '/homeless-shelter'
Matplotlib created a temporary cache directory at /private/tmp/nix-build-python3.13-beziers-0.6.0.drv-1/matplotlib-niea_2rk because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
/nix/store/rs4nl6637achdrs2vcq7y1kvv7wkqrg6-unittest-check-hook/nix-support/setup-hook: line 6:  2275 Trace/BPT trap: 5       /nix/store/j7srs1qjy3pxv9ldhkw84yin7274ffp7-python3-3.13.4/bin/python3.13 -m unittest discover "${flagsArray[@]}"
```

https://gist.github.com/al3xtjames/350fcecb837b54b1720d0fc3bf5d4131#file-python3-13-beziers-0-6-0-drv-log-L224-L226

### Additional context

I can locally reproduce the crashes on both aarch64-darwin and x86_64-darwin, though Hydra isn't hitting it:
- https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.beziers.aarch64-darwin
- https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.beziers.x86_64-darwin

Could it be tied to a specific macOS version? Both of my machines are on macOS 15.5. I'm not sure what Hydra is using.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Lix, like Nix) 2.93.0-pre20250518-33eaaf0
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/alex/.config/nix/nix.conf:/Users/alex/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/alex/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yhcgcnxp8kz9z61kmlw0w0qcawfg9bwi-lix-2.93.0-pre20250518-33eaaf0/share`
 - nixpkgs: `/nix/store/gfwa82ddpxsccq89rm4pnm2bk9y4cprp-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/423083
