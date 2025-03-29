From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: syncthing-init can generate invalid API requests
Date: Sat, 29 Mar 2025 18:36:23 +0000
Message-ID: <394405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394405
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The way *« other settings defined in cleanedConfig which are not "folders" or "devices" »* ([quote] from the module) are updated seems broken in some cases, e.g. in your NixOS configuration doing `settings.defaults.ignore.lines = [ "pattern" ]` results in a query on `/rest/config/defaults` which is not a valid endpoint, and causes a 404.

I have been working around that by doing `settings."defaults/ignore".lines = [ "pattern" ]`, but I think the former syntax is more in line with [POLA].

[quote]: https://github.com/NixOS/nixpkgs/blob/0a5d47a772479763996e04063aa523474e030f89/nixos/modules/services/networking/syncthing.nix#L132-L133
[POLA]: https://en.wikipedia.org/wiki/Principle_of_least_astonishment

### Steps to reproduce

Relevant syncthing NixOS config:

```nix
services.syncthing =
{
  enable = true;
  settings = {
    defaults.ignores.lines = [
      "#include ignore-patterns.txt"
    ];
  };
};
```


### Expected behaviour

A request to `/rest/config/defaults/ignores` instead of `/rest/config/defaults` is made by `syncthing-init`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250329.68e1e9d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/v51pbk1djykv4xr6ahrn66krfarqy52a-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394405
