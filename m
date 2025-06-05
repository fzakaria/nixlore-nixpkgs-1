From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/influxdb2: liveness check is broken when listening on 0.0.0.0 with port different from 8086
Date: Thu, 05 Jun 2025 15:22:56 +0000
Message-ID: <414261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414261
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The liveness check always attempts to use port 8086 when the service is configured to listen on 0.0.0.0: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/databases/influxdb2.nix#L75 , this breaks when the service listens on a different port (e.g. `http-bind-address = "0.0.0.0:8888";`)

### Steps to reproduce

1. set `http-bind-address = "0.0.0.0:8888";`
2. try to start the service
3. The liveness check will fail and the service will be shut down after 90 seconds.

### Expected behaviour

The service should not be killed after 90 seconds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I think either the liveness check address should be configurable as a Nix option (that might have many reasonable usecases), or the actual port value should be parsed out of `http-bind-address`.

### System metadata

➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 25.11 (Xantusia), 25.11.20250527.a71042b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/lbm0bcpp1sdlkh8wjwvfl93z4ma1i1yd-source`

### Notify maintainers

@oddlama , @nickcao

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414261
