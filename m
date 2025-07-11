From: "mlaga97" <mlaga97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker[-compose]: docker-compose fails to find or use installed docker plugins such as buildx
Date: Fri, 11 Jul 2025 14:31:07 +0000
Message-ID: <424333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424333
X-GitHub-Login: mlaga97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Docker compose (`docker compose` or `docker-compose`) fails to use buildx (or any other docker plugin) even if docker is installed with plugin support (such as buildx, which is enabled by default).

### Steps to reproduce

1. Set `virtualisation.docker.enable = true` in configuration.nix and rebuild.
2. Run `docker compose` and `docker buildx` to verify that both plugins are installed and recognized by docker cli.
3. Run `COMPOSE_BAKE=true docker compose build` with pretty much any compose.yml file.
4. Observe that docker compose warns `WARN[0000] Docker Compose is configured to build using Bake, but buildx isn't installed`

### Expected behaviour

Docker compose build with `COMPOSE_BAKE=true` should attempt to use buildx if the docker package has the docker-buildx plugin enabled.

### Screenshots

_No response_

### Relevant log output

```console
$ docker compose version
Docker Compose version 2.36.0

$ docker buildx version
github.com/docker/buildx v0.23.0 

$ COMPOSE_BAKE=true docker compose build
WARN[0000] Docker Compose is configured to build using Bake, but buildx isn't installed 
Compose can now delegate builds to bake for better performance.
 To do so, set COMPOSE_BAKE=true.
```

### Additional context

The docker package enables plugins by performing a `symlinkJoin` of all enabled docker plugins and puts them into a virtual package named `docker-plugins`:
https://github.com/NixOS/nixpkgs/blob/cf2a92bed8bacdac07b19db9a1a5b38f63be5ab7/pkgs/applications/virtualization/docker/default.nix#L239-L247

A `postPatch` hook is then used to replace the hardcoded path that docker expects to look for plugins in with a reference to the contents of `docker-plugins`.
https://github.com/NixOS/nixpkgs/blob/cf2a92bed8bacdac07b19db9a1a5b38f63be5ab7/pkgs/applications/virtualization/docker/default.nix#L289-L297

The docker-compose package, however, does not attempt to perform this substitution:
https://github.com/NixOS/nixpkgs/blob/27e84b1be5627c03d25a42a1ffba1dfaa6764935/pkgs/applications/virtualization/docker/compose.nix

Attempting to add a similar postPatch hook with a substitueInPlace on docker/cli/cli-plugins/manager/manager_unix.go fails since the upstream for compose includes the that file via a URL:
https://github.com/docker/compose/blob/35efa97b7df65254cda20ffccee23fe9449feb1e/pkg/compose/plugins.go#L35

I'm not aware of a way to perform the patching on a go file that is included in the upstream via a URL that is farther upstream, but if there is one then this would be fairly simple to patch in similar way.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250620.b2485d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qvzh8safmlwl7akk3ffgx1mjw8hs2w76-source`

### Notify maintainers

@offlinehacker @vdemeester @periklis @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424333
