From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-jira: conflicts with jira-cli-go
Date: Mon, 03 Feb 2025 11:10:47 +0000
Message-ID: <379075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379075
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Packages `go-jira` and `jira-cli-go` conflict with each other. They both provide `bin/jira`.

### Steps to reproduce

Add `go-jira` and `jira-cli-go` to your packages (using HomeManager in my case)

### Expected behaviour

both packages installed

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/w16y9prdpic0xx6yqrlb45ivxy1jlzq3-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/hi6bmq463xq6i615gz9b4prfnlxs71n2-jira-cli-go-1.5.2/bin/jira' and `/nix/store/c4095i3hxsh32y72i115ilbkdiydapz3-go-jira-1.0.28/bin/jira'
       For full logs, run 'nix log /nix/store/w16y9prdpic0xx6yqrlb45ivxy1jlzq3-home-manager-path.drv'.
```

### Additional context

I suggest `go-jira` binary to be renamed to `gojira` or `go-jira` and/or the `jira-cli-go` binary renamed to `jiracli` or `jira-cli`. 

Happy to do a PR but I'd like the maintainers to first agree on which solution (if any) to go with.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20241220.1c6e20d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos-hardware, stable-22.11"`
 - nixpkgs: `/nix/store/b8l3ndracmly9kyylawrnk32lsrjfy3j-source`

### Notify maintainers

`go-jira`:
@carlosdagos 
@timstott 

`jira-cli-go`:
@bryanasdev000 
@anthonyroussel 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379075
