From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cloudflared: move igress type from attrset to list of attrsets
Date: Mon, 16 Jun 2025 22:37:07 +0000
Message-ID: <417377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417377
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Currently each ingress is specified as an attrset, where the key is the domain and we include a specific config in the value. The problem arises when we want to configure multiple paths for the same domain using the path parameter in the ingress.

I am not sure if there is a trick on how to make it actually work with the way it is currently configured. At least it isn't obvious from the examples and the description of the configuration items.

### Steps to reproduce

Setup a tunnel and define an ingress for the same URL, but different paths:
```nix
ingress = {
  "infra.example.me" = {
    path = "/sonarr.*";
    service = "http://localhost:8989";
  };
  "infra.example.me" = {
    path = "/radarr.*";
    service = "http://localhost:7878";
  };
};
```
This doesn't work since we have the same key, but should produce the following json:
```json
"ingress": [
  {
    "hostname": "infra.example.me",
    "path": "/sonarr.*",
    "service": "http://localhost:8989"
  },
  {
    "hostname": "infra.example.me",
    "path": "/radarr.*",
    "service": "http://localhost:7878"
  },
]
```

### Expected behaviour

We should just be able to provide a list with explicitly providing a hostname as a mandatory argument.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.05 (Warbler), 25.05.20250615.6c64dab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2dxcfxs68pbrvhr2ygh1clwnwg692k1f-source`

### Notify maintainers

@bbigras @anpin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417377
