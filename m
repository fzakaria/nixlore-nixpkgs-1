From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openconnect: 401 unauthorized connecting to updated cisco server
Date: Mon, 24 Mar 2025 20:39:26 +0000
Message-ID: <392852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392852
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Get 401 error, see https://gitlab.com/openconnect/openconnect/-/issues/659

### Steps to reproduce

Attempt to connect to a Cisco server that has been updated to latest version.

### Expected behaviour

Should connect.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Unfortunately only solution for now is to switch to upstream git because upstream hasn't made a working release yet. This seems to solve the problem for me:

```
(pkgs.openconnect.overrideAttrs (old: {
        src = pkgs.fetchFromGitLab {
          owner = "openconnect";
          repo = "openconnect";
          rev = "f17fe20d337b400b476a73326de642a9f63b59c8";
          hash = "sha256-OBEojqOf7cmGtDa9ToPaJUHrmBhq19/CyZ5agbP7WUw=";
        };
      }))
```

Not sure if this is acceptable for nixpkgs, but I can't believe I am the only one affected, so just wanted to log my findings somewhere.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.20250221.11415c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/sbjlznsffq2hi8d44cjwk2mkw0pxy471-source`

### Notify maintainers

@pradeepchhetri @tricktron @alyaeanyx 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/392852
