From: "bn-c" <bn-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/modules/services/networking/cloudflared-managed.nix
Date: Mon, 05 May 2025 04:03:31 +0000
Message-ID: <404270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404270
X-GitHub-Login: bn-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the proposed module

Per Cloudflare's documentation, we can start a tunnel instance using only the provided token:
`docker run cloudflare/cloudflared:latest tunnel --no-autoupdate run --token <token>`

I would like to propose addling a light-weight service using the same method without the need for docker.
```nix
 services.cloudflared2 = {
    enable = true;
    package = pkgs.unstable.cloudflared; # Optional
    tunnels.<tunnel-name>.token = "<secret-token>";
  };
```
Currently the `services.cloudflared` (https://wiki.nixos.org/wiki/Cloudflared) is running in permission issues when it tries to read the .json credentialsFile from my homeuser location.

### Additional context

_No response_

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404270
