From: "ericswpark" <ericswpark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser: default SOCKS5 proxy behavior is forced-off due to config
Date: Sun, 08 Jun 2025 00:10:27 +0000
Message-ID: <414877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414877
X-GitHub-Login: ericswpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Due to the current package configuration forcing the Tor Browser to communicate with the Tor agent over IPC, the usual `9150` port that hosts the Tor SOCKS5 proxy is unavailable for other applications to use. This deviates from expected behavior of the browser, as other distributions/Windows/macOS do not do this to the extent of my knowledge.

I am not sure if this configuration can be overridden (overlays?) but at any rate I think it's a bad idea for a distribution to ship an opinionated default.

The following lines set the option to disable the SOCKS5 port:

https://github.com/NixOS/nixpkgs/blob/d3d2d80a2191a73d1e86456a751b83aa13085d7d/pkgs/by-name/to/tor-browser/package.nix#L264-L268

### Steps to reproduce

1. Launch Tor Browser
2. Attempt to use the SOCKS5 proxy at `localhost:9150`
3. Observe connection failure

### Expected behaviour

Tor Browser should ship with default configurations

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11.20250603.c2a0396`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1zw47fx5h4x65n914j4b9iz0j3v17aw0-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/414877
