From: "harry-xm" <harry-xm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openresty: resty command can not find bin/nginx
Date: Tue, 18 Feb 2025 03:15:37 +0000
Message-ID: <383002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383002
X-GitHub-Login: harry-xm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`resty -e ''` command exits with:

```
ERROR: failed to run command "bin/nginx -g # -e '' -p /tmp/resty_quCpVbrzCG/ -c conf/nginx.conf": No such file or directory
```

### Steps to reproduce

1. Run `resty -e ''` from `openresty`.
2. Observe error.

### Expected behaviour

resty -e '' exits successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`resty` is a Perl script containing the following:

```perl
# OpenResty's build system would patch the following line to initialize
# the $nginx_path variable to point to the path of its own nginx binary
# directly.
my $nginx_path = 'bin/nginx';
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s0ddy7wbaqx8hfj61p2xh3r285hirbl9-source`

### Notify maintainers

@thoughtpolice @lblasc 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383002
