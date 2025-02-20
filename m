From: "pavelpuchok" <pavelpuchok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: robo3t: fails to launch
Date: Thu, 20 Feb 2025 09:53:27 +0000
Message-ID: <383610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383610
X-GitHub-Login: pavelpuchok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

robo3t fails to launch with the following error
```
libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found 
```

### Steps to reproduce

1. On a stable 24.11 version run `nix-shell -p robo3t --run robo3t`

### Expected behaviour

Application launched

### Screenshots

_No response_

### Relevant log output

```console
$ nix-shell -p robo3t --run robo3t
/nix/store/iwka8crbksk6b0qprkr6ign5xrbvafzd-robo3t-1.4.3/lib/robo3t/bin/robo3t: /nix/store/jz2d4gg9dw26cp3mx8a41mlg10y80zsm-curl-8.11.1/lib/libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found (required by /nix/store/iwka8crbksk6b0qprkr6ign5xrbvafzd-robo3t-1.4.3/lib/robo3t/bin/robo3t)
```

### Additional context

Possible affected by this PR https://github.com/NixOS/nixpkgs/pull/342030.
Current workaround is to run it with 23.05 release:
```
NIXPKGS_ALLOW_INSECURE=1 nix-shell -p robo3t  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-23.05.tar.gz --run robo3t
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 24.11 (Vicuna), 24.11.20250213.0b73e36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/h3g3hcnwm00lhr41fj9d9ahy002d6h7k-source`

### Notify maintainers

@emanueleperuffo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383610
