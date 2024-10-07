From: "nixupp" <nixupp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hash mismatch jaxlib (built with bazel and cuda support)
Date: Mon, 07 Oct 2024 18:36:06 +0000
Message-ID: <346686.c2397621546@nixpkgs.nixlore.dev>
In-Reply-To: <346686@nixpkgs.nixlore.dev>
References: <346686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346686#issuecomment-2397621546
X-GitHub-Login: nixupp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error so I'll file a 

# Proper bug report
### Describe the bug
Package  python311Packages.jaxlib (bazel-build-jaxlib) have a mismatched hash if `cudaSupport = true`

```
error: hash mismatch in fixed-output derivation '/nix/store/wf16dhdpavb09vqssd0lvx622wy7n616-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv':
         specified: sha256-VGNMf5/DgXbgsu1w5J1Pmrukw+7UO31BNU+crKVsX5k=
            got:    sha256-IjsUIfCLcZiAdwNAmM1ul0dxT6XAHpQCDNFnjIPp1gc=
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `cudaSupport = true`
2. Add `python311Packages.jaxlib` to system environment packages
3. `nixos-rebuild test`
4. Get the mismatch

### Expected behavior
Hash matches

### Notify maintainers
@ndl Could you please fix this?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.5532.90fe4c010368`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Also, should this go under [6.topic: reproducible builds](https://github.com/NixOS/nixpkgs/labels/6.topic%3A%20reproducible%20builds)?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
