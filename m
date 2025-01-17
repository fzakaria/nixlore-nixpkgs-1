From: "neongreen-sc" <neongreen-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nb: `nb shell` doesn't work (uses normal bash but should be using interactive bash?)
Date: Fri, 17 Jan 2025 18:37:49 +0000
Message-ID: <374606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374606
X-GitHub-Login: neongreen-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

nix-packaged nb seems to use a normal `bash`:

```
❯ head ~/.nix-profile/bin/nb
#!/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
```

However, commands like `nb shell` depend on having interactive bash.


### Steps to reproduce

Try `nix-shell -p nb --command 'nb shell'` and then pressing the up arrow.

You should see `nb` history, but since it uses non-interactive bash, I expect you will see `^[[A` or smth like that instead.


### Expected behaviour

up/down arrows in `nb shell` should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-305.19.1.el8_4.x86_64, Red Hat Enterprise Linux, 8.4 (Ootpa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - nixpkgs: `/apps/strats/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@toonn 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374606
