From: "knoopx" <knoopx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postcss-cli: hash mismatch on esbuild dependency
Date: Thu, 27 Mar 2025 10:10:16 +0000
Message-ID: <393671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393671
X-GitHub-Login: knoopx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

postcss-cli fails to build due to hash mismatch on `@esbuild/linux-x64`.

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/5pf4yg3grgzwqcjf0s1gy8lf9zh7qjdl-linux-x64-0.25.1.tgz.drv':
┃          specified: sha512-9yl91rHw/cpwMCNytUDxwj2XjFpxML0y9HAOH9pNVQDpQrBxHy01Dx+vaMu0N1CKa/RzBD2hB4u//nfc+Sd3Cw==
┃             got:    sha512-xbfUhu/gnvSEg+EGovRc+kjBAkrvtk38RlerAzQxvMzlB4fXpCFCeUAYzJvrnhFtdeyVCDANSjJvOvGYoeKzFA==
```

location: https://github.com/NixOS/nixpkgs/blob/dff5452805e81382647bae45c41767f1b6b7b1f9/pkgs/development/node-packages/overrides.nix#L175

workaround:
```
postcss-cli.override (oldAttrs: {
  dependencies = builtins.map (x:
    if x.packageName == "@esbuild/linux-x64"
    then
      (x
        // {
          src = fetchurl {
            url = "https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-${x.version}.tgz";
            sha512 = "sha512-xbfUhu/gnvSEg+EGovRc+kjBAkrvtk38RlerAzQxvMzlB4fXpCFCeUAYzJvrnhFtdeyVCDANSjJvOvGYoeKzFA==";
          };
        })
    else x)
  oldAttrs.dependencies;
})
```

### Steps to reproduce

build postcss-cli

### Expected behaviour

builds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-zen1, NixOS, 25.05 (Warbler), 25.05.20250325.25d1b84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/9pczav9p5fbrd6adnnx6zrl73jbn6a6j-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393671
