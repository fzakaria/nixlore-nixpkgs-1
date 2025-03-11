From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: nixos container with private networking no longer start
Date: Tue, 11 Mar 2025 22:13:49 +0000
Message-ID: <389104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389104
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since my last nixpkgs update, my nixos containers that use the acme module no longer start. They hang indefinitely trying to start acme-*.service. At this point the container has no network connectivity as the routes from the host namespace are only set up once the container reaches running state (which is arguably also suboptimal, but that's another discussion).

### Steps to reproduce

Configure a nixos container with private networking and the acme module, for example with 
```
  containers.test = {
    privateNetwork=true;
    hostAddress = "10.0.0.1";
    localAddress = "10.0.0.2";
    autoStart = true;
    config.security.acme = {
      certs."foo.bar" = { dnsProvider = "rfc2133"; email = "a@b.c"; };
      acceptTerms = true;
    };
  };
```


and activate the configuration. Observe that the journal contains lines like
```
Mar 11 23:02:31 apple container test[33773]: [    **] A start job is running for Renew ACME certificate for foo.bar (35s / no limit)
```
and the container startup never finishes.

### Expected behaviour

The container reaches running state (possibly with a failed acme service, which is eventuelly restarted by the timer once the container is running and has network connectivity).

### Additional context

At first glance, I suspect the recent refactoring #355087.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulli/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulli/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulli/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulli/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/arlvp57h8hxhfq256hnklyv0i2zl6zrz-lix-2.91.1/share`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`


### Notify maintainers

@NixOS/acme 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389104
