From: "Readf0x" <Readf0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: passt not in service path
Date: Mon, 21 Apr 2025 21:20:12 +0000
Message-ID: <400643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400643
X-GitHub-Login: Readf0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When attempting to start a vm with an interface using usermode networking and the passt backend, libvirt with throw an error about passt missing.

### Steps to reproduce

Create a network interface like such:
```xml
<interface type="user">
  <backend type="passt"/>
</interface>
```
Attempt to start the vm.

### Expected behaviour

It should start normally.

### Screenshots

_No response_

### Relevant log output
```console
Error starting domain: Cannot find 'passt' in path: No such file or directory

Traceback (most recent call last):
  File "/nix/store/b9mwgvmm489s2hazdd1hj043rlm601yy-virt-manager-5.0.0/share/virt-manager/virtManager/asyncjob.py", line 71, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/nix/store/b9mwgvmm489s2hazdd1hj043rlm601yy-virt-manager-5.0.0/share/virt-manager/virtManager/asyncjob.py", line 107, in tmpcb
    callback(*args, **kwargs)
  File "/nix/store/b9mwgvmm489s2hazdd1hj043rlm601yy-virt-manager-5.0.0/share/virt-manager/virtManager/object/libvirtobject.py", line 57, in newfn
    ret = fn(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b9mwgvmm489s2hazdd1hj043rlm601yy-virt-manager-5.0.0/share/virt-manager/virtManager/object/domain.py", line 1384, in startup
    self._backend.create()
  File "/nix/store/8knv7ylnyjz9c34k2kxaifn9kaf2vssj-python3.12-libvirt-11.0.0/lib/python3.12/site-packages/libvirt.py", line 1379, in create
    raise libvirtError('virDomainCreate() failed')
libvirt.libvirtError: Cannot find 'passt' in path: No such file or directory
```
### Additional context

This can be solved by simply adding passt to the path option for the libvirtd service.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

### Notify maintainers

@fpletz @globin @lovesegfault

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400643
