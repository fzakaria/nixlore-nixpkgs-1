From: "Jacques-z" <Jacques-z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atop: systemd service ignores certain `settings` due to hardcoded defaults
Date: Sun, 13 Apr 2025 06:10:03 +0000
Message-ID: <398287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398287
X-GitHub-Login: Jacques-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`interval` set in `programs.atop.settings` ignored due to the env values set in the service template.

### Steps to reproduce

Set
```nix
programs.atop = {
  enable = true;
  settings = {
    interval = 5;
  };
};
```
and `atop` still writes into disk per `600` sec. 

### Expected behaviour

respect interval set in the `settings`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I believe this can be fixed by remove envs in `/pkgs/by-name/at/atop/atop.service.patch`. And if necessary, move these default values to `programs.atop.settings`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250405.42a1c96`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/inbabfz8n7fxflkis0a05zcli4a1q2bp-source`


### Notify maintainers

@7c6f434c 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398287
