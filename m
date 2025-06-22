From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sabnzbd: Process failes with INVALIDARGUMENT error
Date: Sun, 22 Jun 2025 14:56:37 +0000
Message-ID: <419012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419012
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After enabling the sabnzbd service the process fails imminently after starting with the following being logged:

```
Jun 22 10:17:39 downloader systemd[1]: Starting sabnzbd server...
Jun 22 10:17:41 downloader systemd[1]: sabnzbd.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Jun 22 10:17:41 downloader systemd[1]: sabnzbd.service: Failed with result 'exit-code'.
Jun 22 10:17:41 downloader systemd[1]: Failed to start sabnzbd server.
Jun 22 10:17:41 downloader systemd[1]: sabnzbd.service: Consumed 2.102s CPU time, 50.9M memory peak.
```

### Steps to reproduce

1. Set the following options

```nix
services.sabnzbd = {
    enable = true;
    openFirewall = true;
};
```
2. Preform a rebuild

### Expected behaviour

Sabnzbd successfully starts upon rebuild or when executing systemctl start sabnzbd.service

### Screenshots

_No response_

### Relevant log output

```console
Jun 22 10:17:39 downloader systemd[1]: Starting sabnzbd server...
Jun 22 10:17:41 downloader systemd[1]: sabnzbd.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Jun 22 10:17:41 downloader systemd[1]: sabnzbd.service: Failed with result 'exit-code'.
Jun 22 10:17:41 downloader systemd[1]: Failed to start sabnzbd server.
Jun 22 10:17:41 downloader systemd[1]: sabnzbd.service: Consumed 2.102s CPU time, 50.9M memory peak.
```

### Additional context

_No response_

### System metadata

vendion on thor nix on  master [!] via ❄️  impure (nix-shell-env) took 39m5s
✗ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers

@jojosch 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/419012
