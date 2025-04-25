From: "yeldiRium" <yeldiRium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: proxy does not set HTTP_PROXY, HTTPS_PROXY
Date: Fri, 25 Apr 2025 11:01:14 +0000
Message-ID: <401710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401710
X-GitHub-Login: yeldiRium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Setting either of the config options networking.{proxy, http_proxy, https_proxy} does not set the uppercase environment variables HTTP_PROXY, HTTPS_PROXY, which some programs use instead of the lowercase ones.

This can be fixed by setting the appropriate variables here: https://github.com/NixOS/nixpkgs/blob/8a2f738d9d1f1d986b5a4cd2fd2061a7127237d7/nixos/modules/config/networking.nix#L239-L244

I do not know if any tests need to be adjusted and how testing works in general. Otherwise I would submit a PR.

### Steps to reproduce

```nix
{
  config: {
    networking.proxy.default = "anything";
  };
}
```

### Expected behaviour

I expect the environment variables HTTP_PROXY and HTTPS_PROXY to be set.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401710
