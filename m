From: "Sporif" <Sporif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gotify-server: unnecessary reference to go compiler
Date: Sun, 29 Jun 2025 14:31:03 +0000
Message-ID: <421009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421009
X-GitHub-Login: Sporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

gotify-server contains an unnecessary reference to the go compiler. The reference was added in c55af95 but is no longer necessary (I believe since https://github.com/gotify/server/pull/581). I'm using an overlay to remove the reference and the ui still works.
```
gotify-server = prev.gotify-server.overrideAttrs (prevAttrs: {
  preBuild = prevAttrs.preBuild + ''
    # allowGoReference = false; # setting to false or null doesn't seem to work
    export GOFLAGS="$GOFLAGS -trimpath"
  '';
});
```


### Steps to reproduce

1. `nix build nixpkgs#gotify-server && nix-store --query --references result`
2. Reference to go compiler in output


### Expected behaviour

No reference to go compiler in output

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0+1`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421009
