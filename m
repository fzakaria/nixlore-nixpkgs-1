From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor: no http request timeout
Date: Wed, 09 Apr 2025 08:51:43 +0000
Message-ID: <397309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397309
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `session.get` [call](https://github.com/NixOS/nixpkgs/blob/3f007172c94b977583b56f72518536319c3fde34/pkgs/build-support/rust/fetch-cargo-vendor-util.py#L48) should have a timeout set as recommended by the docs https://requests.readthedocs.io/en/latest/user/advanced/#timeouts

One example we've seen this be a problem are on systems with broken ipv6. The request will be made to the IPv6 address first but the request never completes and hangs forever. Ideally, the request would timeout and try an IPv4 address next (or implement [happy eyeballs](https://everything.curl.dev/usingcurl/connections/happy.html).

IPv6 regardless, it really should probably have a timeout to handle network issues gracefully.

### Steps to reproduce

1. Setup a system with ipv6 enabled but unroutable
2. `nix-build` any package that uses `useFetchCargoVendor`

### Expected behaviour

The build should not hang

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

   - system: `"x86_64-linux"`
   - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.716793.a880f49904d6`
   - multi-user?: `yes`
   - sandbox: `yes`
   - version: `nix-env (Nix) 2.24.13`
   - channels(root): `"nixos-24.11"`
   - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397309
