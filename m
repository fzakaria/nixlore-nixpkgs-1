From: "EmilCh" <EmilCh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubelet: unable to initialize unpacker: no unpack platforms defined: invalid argument
Date: Sat, 07 Jun 2025 08:39:16 +0000
Message-ID: <414683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414683
X-GitHub-Login: EmilCh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

One of my kubernetes nodes also has some ZFS volummes. Since nix is detecting zfs it wants to use zfs as containterd storage backend. Solved that by mounting a zfs volume to /var/lib/containerd.

Since I upgraded to 25.05 on this machine kubelet throws errors like
`
Jun 07 10:16:24 worker4 kubelet[30478]: E0607 10:16:24.236685   30478 pod_workers.go:1301] "Error syncing pod, skipping" err="failed to \"StartContainer\" for \"wp\" with ImagePullBackOff: \"Back-off pulling image \\\"registry/wp:1744918762\\\": ErrImagePull: rpc error: code = InvalidArgument desc = failed to pull and unpack image \\\"registry/wp:1744918762\\\": unable to initialize unpacker: no unpack platforms defined: invalid argument\"" pod="wp-dfb86f9c7-6n8rr" podUID="2ef5b75e-e549-43a4-9919-d9ffdc4c2140"`

Thank you



### Steps to reproduce

relevant in configuration.nix:

`let
  zfsCompatibleKernelPackages = lib.filterAttrs (
    name: kernelPackages:
    (builtins.match "linux_[0-9]+_[0-9]+" name) != null
    && (builtins.tryEval kernelPackages).success
    && (!kernelPackages.${config.boot.zfs.package.kernelModuleAttribute}.meta.broken)
  ) pkgs.linuxKernel.packages;
  latestKernelPackage = lib.last (
    lib.sort (a: b: (lib.versionOlder a.kernel.version b.kernel.version)) (
      builtins.attrValues zfsCompatibleKernelPackages
    )
  );
in

{
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.extraPools = [ "zfs" ];

  
  services.kubernetes = let
    api = "https://${kubeMasterHostname}:${toString kubeMasterAPIServerPort}";
  in
  {
   roles = ["node"];
   masterAddress = kubeMasterHostname;
   easyCerts = true;

   kubelet.kubeconfig.server = api;
   apiserverAddress = api;
   addons.dns.enable = true;
   kubelet.extraOpts = "--fail-swap-on=false";
  };

}`

### Expected behaviour

pods should run 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05.803471.4792576cb003`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/wgarwr2y1718k6vn82jw5jnh98h895j6-nixos-25.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414683
