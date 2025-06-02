From: "allarac" <allarac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.certbot-dns-inwx: Missing dependency inwx-domrobot
Date: Mon, 02 Jun 2025 08:01:38 +0000
Message-ID: <413164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413164
X-GitHub-Login: allarac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Unable to install certbot with the plugin `certbot-dns-inwx` because it seems to be missing the dependency `inwx-domrobot`. 

python313Packages.certbot-dns-inwx also fails to install for a different reason.

Tested on both, 24.11 with a configuration.nix that attempts to install the plugin -- which consequently fails to upgrade -- as well as a "naked" 25.05 without certbot installed.

### Steps to reproduce

Option A:

```lua
environment.systemPackages = with pkgs; [
    (certbot.withPlugins (ps: with ps; [certbot-dns-inwx]))
];
```

Option B:
nix-shell -p python312Packages.certbot-dns-inwx

### Expected behaviour

The expected behavior that the package can be installed.

### Screenshots

_No response_

### Relevant log output

```console
$ nixos-rebuild boot --upgrade
Successfully built certbot_dns_inwx-3.0.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for certbot_dns_inwx-3.0.1-py3-none-any.whl
  - inwx-domrobot not installed
error: builder for '/nix/store/4w0y3bgnypy8gaiyjl2ww86ci1dh56yz-python3.12-certbot-dns-inwx-3.0.1.drv' failed with exit code 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.717984.ba8b70ee098b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@onny 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413164
