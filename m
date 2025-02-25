From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3d: failed to find cpuset cgroup (v2)
Date: Tue, 25 Feb 2025 15:28:17 +0000
Message-ID: <385044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385044
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When creating a cluster, k3d will get stuck during node startup:

```bash
INFO[0029] Starting cluster 'mycluster'
INFO[0029] Starting servers...
INFO[0029] Starting node 'k3d-mycluster-server-0'
```

Looking at `docker logs k3d-mycluster-server-0`, you will find:

```bash
time="2025-02-25T15:10:30Z" level=info msg="Wrote kubeconfig /output/kubeconfig.yaml"
time="2025-02-25T15:10:30Z" level=info msg="Run: k3s kubectl"
time="2025-02-25T15:10:30Z" level=fatal msg="Error: failed to find cpuset cgroup (v2)"
E0225 15:10:30.123340     126 memcache.go:265] "Unhandled Error" err="couldn't get current server API group list: Get \"https://127.0.0.1:6443/api?timeout=32s\": dial tcp 127.0.0.1:6443: connect: connection refused"
```

### Steps to reproduce

1. Set up Docker and k3d in your `configuration.nix`:

   ```nix
   { pkgs, ... }:
   {
     virtualisation.docker.rootless = {
       enable = true;
       setSocketVariable = true;
     };

     environment.systemPackages = with pkgs; [ k3d ];
   }
   ```
3. Run `k3d cluster create mycluster`

### Expected behaviour

k3d should be able to start the node

### Relevant log output

```console
time="2025-02-25T15:10:30Z" level=info msg="Wrote kubeconfig /output/kubeconfig.yaml"
time="2025-02-25T15:10:30Z" level=info msg="Run: k3s kubectl"
time="2025-02-25T15:10:30Z" level=fatal msg="Error: failed to find cpuset cgroup (v2)"
E0225 15:10:30.123340     126 memcache.go:265] "Unhandled Error" err="couldn't get current server API group list: Get \"https://127.0.0.1:6443/api?timeout=32s\": dial tcp 127.0.0.1:6443: connect: connection refused"
```

### Additional context

There's a relevant issue opened upstream:

- https://github.com/k3d-io/k3d/discussions/1422

But no solutions. A common solution to this problem is to set certain kernel params such as `cgroup_enable`, but those params are exclusive to Raspberry Pi devices which I am not currently using.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

@kuznero @jlesquembre @ngerstle @06kellyjac @ricochet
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385044
