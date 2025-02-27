From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust/cargo/rustPlatform: Override footguns
Date: Thu, 27 Feb 2025 05:06:16 +0000
Message-ID: <385473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385473
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

One nice pattern Nix has for overriding derivations is the `pkgs.callPackage ./file.nix { thing = newThing; }`. This often works well. But there is a case it does not work well and nix will actively tell the user to do the wrong thing. This is when using and overriding rustPlatform. I use this a lot at work for cross building and other various things. 

### Steps to reproduce

1. Make the simple and obvious implementation
https://github.com/RossSmyth/rustNixExample/blob/779da1541725677af700105e0e23371ebca3a285/default.nix
2. In the top level file override the toolchain with nightly or whatever is desired
https://github.com/RossSmyth/rustNixExample/blob/779da1541725677af700105e0e23371ebca3a285/flake.nix#L28-L30
3. `nix build`
4. See a warning
```nix
evaluation warning: rustPlatform.rust.rustc is deprecated. Use rustc instead.
evaluation warning: rustPlatform.rust.cargo is deprecated. Use cargo instead.
```
5. Naively make the change it suggestions
https://github.com/RossSmyth/rustNixExample/commit/0a01ff236d9a80692be5609a9a22947ab4093e39
6. Build breaks, or worse, silently works for now.

### Expected behaviour

I expect that overriding the rustPlatform does the right thing. I also expect that warnings tell me to do the right thing. But intead the wrong version of rust is added to my build closure (whatever is in nixpkgs), and the rust-overlay is removed.

### Screenshots

_No response_

### Relevant log output

```console
nix-diff output:

• The set of input derivation names do not match:
    - rust-minimal-1.85.0
    + cargo-1.84.1
    + rustc-wrapper-1.84.1
• The environments do not match:
    nativeBuildInputs=''
    /nix/store/dns8d2jjqyk3dass4vnvwddsyl9zgc4y-rust-minimal-1.85.0/nix/store/4ranj0rglfp2ggycci9fmnkjc6z7zsd2-rustc-wrapper-1.84.1 /nix/store/dns8d2jjqyk3dass4vnvwddsyl9zgc4y-rust-minimal-1.85.0/nix/store/ac8da0sqpg4pyhzyr0qgl26d5dnpn7qp-cargo-1.84.1
''
    src=''
    /nix/store/64zakclv6yl1a30r77d5iahk8jwa73jy-xwlvsm5ka5cn55j6q3s4wh6df2njyrhx-source/nix/store/3psmj9hk9jl54g4wwilnqayd8s8ba89g-r104qgsabqmjkz2rgvb2zjz7lsyhqgia-source
''
```

### Additional context

The alternative is to do
```nix
callPackage ./default.nix {
    inherit rustPlatform;
    rustc = toolchain;
    cargo = toolchain;
}
```
or something along those lines. But that's sort of annoying to write, as you write the same thing twice. Also it is definitely a footgun for those unaware. I'm not sure what the best solution is, but the current diagnostics are quite misleading.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`
```

### Notify maintainers

#294432
#230951 
@alyssais 
@Havvy 
@NixOS/rust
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385473
