From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/coturn: boot-time race causes late-initialised network interfaces to not be usable
Date: Sat, 08 Mar 2025 15:24:35 +0000
Message-ID: <388235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388235
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When coturn starts up, it appears to only listen on the interface addresses that are online at that time.

If an Ethernet device has not completed DHCP yet, then coturn won't be usable on that interface until it is restarted.

See also: https://github.com/coturn/coturn/issues/558#issuecomment-971599196 (workaround included)

### Steps to reproduce

1. Configure a fairly vanilla coturn config
2. Configure an Ethernet network with DHCP
3. Boot NixOS

### Expected behaviour

when the Ethernet network comes online, coturn should be usable by clients originating from that network

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It seems a workaround is to explicitly listen on wildcard addresses (see https://github.com/coturn/coturn/issues/558#issuecomment-971599196).

As far as I know this is doable with something like

```nix
    services.coturn.listening-ips = [
      '::'
      '0.0.0.0'
    ];
```

(testing required)


This is doable by module users themselves, but in my opinion it'd be nice for the out-of-box default configuration to not exhibit this race condition.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250122.47addd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/5kvd3cn4cld24l2cs07m4hw3hwlqq104-source`

### Notify maintainers

(I don't see where the maintainers for the module are listed, but I know @mweinelt had some involvement previously :))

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
GitHub: https://github.com/NixOS/nixpkgs/issues/388235
