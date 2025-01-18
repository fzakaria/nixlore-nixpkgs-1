From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: librewolf with nativeMessagingHosts
Date: Sat, 18 Jan 2025 20:23:49 +0000
Message-ID: <374882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374882
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build `pkgs.librewolf.override { nativeMessagingHosts = [ pkgs.tridactyl-native ]; }`. I can also reproduce this with `ff2mpv` in place of `tridactyl-native`, so the specific nativeMessagingHost is likely irrelevant. I also don't think that this is an issue with the standard firefox wrapper function shared among various firefox forks, as the above snippet with firefox instead of librewolf also builds.

Alternatively, this will also end up happening with the `packages.firefox` NixOS module, which ends up doing the same thing:
```nix
programs.firefox = {
  enable = true;
  package = pkgs.librewolf;
  nativeMessagingHosts.packages = with pkgs; [ tridactyl-native ];
};
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled

Builder called die: makeWrapper doesn't understand the arg -p
Backtrace:
185 makeShellWrapper /nix/store/9cdcy8k4zp8zm03kpqf49xghfk1c451l-make-shell-wrapper-hook/nix-support/setup-hook
37 makeWrapper /nix/store/9cdcy8k4zp8zm03kpqf49xghfk1c451l-make-shell-wrapper-hook/nix-support/setup-hook
1818 genericBuild /nix/store/d0gfdcag8bxzvg7ww4s7px4lf8sxisyx-stdenv-linux/setup
4 main /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.70, NixOS, 25.05 (Warbler), 25.05.20250110.e6752bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2jv75ss8rza777xqgklzq4syx56xd9zc-source`

Note: the above nixpkgs version is not what this has been reproduced on; I can reproduce this on nixos-unstable-small, currently at 09c71b16e6efc9e90edae7eb8b63348702ff9a85.

### Notify maintainers

@squalus
@DominicWrege 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374882
