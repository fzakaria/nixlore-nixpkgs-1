From: "deoktr" <deoktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/podman: AppArmor enabled but not found by Podman
Date: Sat, 15 Feb 2025 18:19:27 +0000
Message-ID: <382383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382383
X-GitHub-Login: deoktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Podman doesn't find AppArmor to load profile with `--security-opt apparmor=` flag.

### Steps to reproduce

With this Nix config:

```nix
security.apparmor.enable = true;
virtualisation.podman.enable = true;
security.apparmor.policies.foo.profile = ''
  profile foo {
    /tmp r,
  }
'';
```

Making sure AppArmor is running and profile `foo` is loaded:

```bash
sudo aa-status
apparmor module is loaded.
# ...
1 profiles are in complain mode.
   foo
```

Run:

```bash
sudo podman run --rm -it --security-opt apparmor=foo bash
```

Output:

```
Error: apparmor profile "foo" specified, but Apparmor is not enabled on this system
```

### Expected behaviour

Expected the container to start with the Apparmor profile loaded on it.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Documentation for [--security-opt with Podman](https://docs.podman.io/en/v4.6.0/markdown/options/security-opt.html) and [--security-opt with Apparmor in Docker](https://docs.docker.com/engine/security/apparmor/).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `not found`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/382383
