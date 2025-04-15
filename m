From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.kubernetes.addons.dns: Pulls amd64 image on aarch64/arm64
Date: Tue, 15 Apr 2025 15:29:31 +0000
Message-ID: <398895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398895
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using the `services.kubernetes` service with the cordns addon enabled (default) on arm64, the kubelet service instructs containerd to import the coredns-1.10.1 image (/nix/store/fxjg0rchan47zkfipcnkix643n97x38g-docker-image-coredns-coredns-1.10.1.tar). This image is labaled as "multi-platform" on Dockerhub but ctr still fails.

When extracting the tarball mentioned above and inspecting the `ead0a4a53df89fd173874b46093b6e62d8c72967bbf606d672c9e8c9b601a4fc.json`, it reveals that the architecture is set to "amd64". 

There seem to be multiple similar open issues upstream:
- https://github.com/coredns/coredns/issues/7086
- https://github.com/coredns/coredns/issues/5363
- https://github.com/kubernetes/kubernetes/issues/113543

My fix is to hardcode a different coredns dockerimage for the module. However that one also has a different version:
```
    addons.dns = {
      enable = true;
      coredns = {
        imageName = "coredns/coredns";
        imageDigest = "sha256:4779e7517f375a597f100524db6f7f8b5b8499a6ccd14aacfa65432d4cfd5789";
        finalImageTag = "arm64-1.12.1";
        sha256 = "sha256-z3TUo76w7CyYyf5Z6lVHw/F9nZQ501CZ9NNVFFWcX58=";
      };
```

My proposed solution would be to use nix to build the coredns docker image and not rely on the image on Dockerhub to be correct.

### Steps to reproduce

1. Enable services.kubernetes on arm64
2. Switch to the new configuration
3. Observe that kubelet systemd service fails to start and systemd containerd service logs errors as well.

### Expected behaviour

Expect the services to start properly

### Screenshots

_No response_

### Relevant log output

```console
kubelet.systemd log:

Seeding container image: /nix/store/fxjg0rchan47zkfipcnkix643n97x38g-docker-image-coredns-coredns-1.10.1.tar
ctr: rpc error: code = Unknown desc = image might be filtered out
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

No maintainers in the sourcecode found. Trying to ping people from git history:
@Mic92
@srhb
@jonringer 
@zowoq


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398895
