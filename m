From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-compose v1 fails to bring up any compose file with podman v5.0
Date: Tue, 23 Apr 2024 21:36:22 +0000
Message-ID: <306398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306398
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`docekr-compose up` v1 fails with
```
ERROR: runtime error: index out of range [0] with length 0
```
with even the trivial `docker-compose.yaml`
```yaml
version: '3.4'
```
when using podman v5.0 as the OCI container backend.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use podman 5.0
2. Run `docker-compose up` with a valid `docker-compose.yaml` using `docker-compose_1`

### Expected behavior
`docker-compose` should bring up services specified in the compose file.

### Additional context
[`arion`](https://github.com/hercules-ci/arion) still uses `docker-compose_1` under the hood, so affects deployments using it.

https://github.com/hercules-ci/arion/issues/237

### Notify maintainers
@Frostman
@NixOS/podman 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306398
