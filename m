From: "tyler-stefani" <tyler-stefani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/oci-containers: Rootless docker clashes with oci docker backend
Date: Fri, 31 Jan 2025 02:59:55 +0000
Message-ID: <378182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378182
X-GitHub-Login: tyler-stefani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Using docker in rootless mode alongside any oci containers with docker as the backend produces a state where two docker sockets are present. This means any docker commands run in rootless mode will not be able to see any of the running containers on the standard docker socket.

### Steps to reproduce

1. Enable docker in rootless mode `virtualisation.docker.rootless.enable = true`
2. Set the oci container backend to docker `virtualisation.oci-containers.backend = "docker"`
3. Run any container through the oci container module `virtualisation.oci-containers.containers.<name> = { ... }`
4. Rebuild the system
5. run `docker ps`

The results of docker ps will be empty even though the docker containers from the oci module are running.

### Expected behaviour

oci containers should be able to use the docker socket in rootless mode, or this combination of configurations should produce a warning.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378182
