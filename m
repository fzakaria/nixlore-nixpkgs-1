From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: isso 0.13.0 build test fails
Date: Sun, 29 Oct 2023 02:35:39 +0000
Message-ID: <264081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264081
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
isso fails to install following the update to 0.13.0; Its test suite fails as detailed below

### Additional context
```
E       AssertionError: 200 != 403

isso/tests/test_comments.py:276: AssertionError
=============================== warnings summary ===============================
../../nix/store/7fvf8hczc46hcj6capnlnk627pf5n9p2-isso-0.13.0/lib/python3.11/site-packages/isso/__init__.py:28
  /nix/store/7fvf8hczc46hcj6capnlnk627pf5n9p2-isso-0.13.0/lib/python3.11/site-packages/isso/__init__.py:28: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
    import pkg_resources

isso/tests/test_comments.py::TestComments::testFetchAuthorization
  /build/source/isso/tests/test_comments.py:274: DeprecationWarning: The first parameter 'server_name' is no longer used, and will be removed in Werkzeug 2.4. The first parameter is 'key'. Use the 'domain' parameter instead.
    self.client.delete_cookie('localhost.local', '1')

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED isso/tests/test_comments.py::TestComments::testFetchAuthorization - AssertionError: 200 != 403
================== 1 failed, 88 passed, 2 warnings in 14.59s ===================
error: builder for '
/nix/store/3rchyxyiin5k0j9cdk5d12xq4pgmsyp8-isso-0.13.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/g8l202a0ii861z3lyf517zbram1vydjp-unit-isso.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5ibmzxy1s32zirvwivxhracx4nkkfl5f-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j2swixvyfqdc11bpvdngk0dhxj6h7sac-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kf6yz09as6rip0fn6jm8k4g25sjwnhzd-nixos-system-emet-selch-23.11pre541036.63678e9f3d3a.drv' failed to build
```

### Notify maintainers

@fgaz @RaitoBezarius (since you were the last one to update the package)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.22-hardened1, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"agenix, home-manager, nixos, nixos-mailserver"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264081
