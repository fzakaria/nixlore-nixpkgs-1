From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fdroidserver: TypeError when running `fdroid` commands
Date: Mon, 05 May 2025 07:00:06 +0000
Message-ID: <404295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404295
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When I run `fdroid` commands, a TypeError is thrown.

### Steps to reproduce
```shell
git clone https://gitlab.com/fdroid/fdroiddata.git
cd fdroiddata
nix-shell -p fdroidserver --run 'fdroid readmeta'
```
### Expected behaviour

Runs the command without an error.

### Screenshots

_No response_

### Relevant log output
```console
2025-05-04 23:58:30,981 WARNING: unsafe permissions on 'config.yml' (should be 0600)!
2025-05-04 23:58:30,981 CRITICAL: Unknown exception found!
Traceback (most recent call last):
  File "/nix/store/nml950105spw11fq91k171mgq32d0flz-fdroidserver-2.3a2/bin/.fdroid-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/nml950105spw11fq91k171mgq32d0flz-fdroidserver-2.3a2/lib/python3.12/site-packages/fdroidserver/__main__.py", line 222, in main
    raise e
  File "/nix/store/nml950105spw11fq91k171mgq32d0flz-fdroidserver-2.3a2/lib/python3.12/site-packages/fdroidserver/__main__.py", line 203, in main
    mod.main()
  File "/nix/store/nml950105spw11fq91k171mgq32d0flz-fdroidserver-2.3a2/lib/python3.12/site-packages/fdroidserver/readmeta.py", line 30, in main
    common.read_config()
  File "/nix/store/nml950105spw11fq91k171mgq32d0flz-fdroidserver-2.3a2/lib/python3.12/site-packages/fdroidserver/common.py", line 544, in read_config
    fill_config_defaults(config)
  File "/nix/store/nml950105spw11fq91k171mgq32d0flz-fdroidserver-2.3a2/lib/python3.12/site-packages/fdroidserver/common.py", line 328, in fill_config_defaults
    exp = expand_path(v)
          ^^^^^^^^^^^^^^
  File "/nix/store/nml950105spw11fq91k171mgq32d0flz-fdroidserver-2.3a2/lib/python3.12/site-packages/fdroidserver/common.py", line 320, in expand_path
    path = os.path.expanduser(path)
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen posixpath>", line 259, in expanduser
TypeError: expected str, bytes or os.PathLike object, not dict
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.717296.5630cf13ccea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@linsui @jugendhacker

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404295
