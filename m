From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/factorio: disable builting mods introduced with Factorio Space Age
Date: Sat, 22 Mar 2025 19:32:39 +0000
Message-ID: <392183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392183
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The Factorio module currently installs built-in mods (like Space Age) even when they are not explicitly specified. This results in players being unable to join servers if they do not own these mods, which is not the intended behavior.

I am creating this issue to make life easier for those who encounter this problem.
There is already a potential fix in progress ([#388285](https://github.com/NixOS/nixpkgs/pull/388285)), but I am opening this issue regardless to document the problem and track its resolution.

Let me know if more information or testing is needed.

### Steps to reproduce

1. Set up a Factorio server using the NixOS module without specifying any mods: 
```
{
  services.factorio = {
    enable = true;
    openFirewall = true;
  };
}
```

2. Start the server
3. Try to join the server from a client without built-in mods like Space Age.

### Expected behaviour

The server should not automatically include built-in mods that are not explicitly listed in the configuration. Clients without these mods should be able to connect without issues.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392183
