From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libfprint-tod-1.90.7
Date: Thu, 13 Mar 2025 19:39:46 +0000
Message-ID: <389620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

enable following options
```
  services.fprintd.enable = true;
  services.fprintd.tod.enable = true;
  services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix-550a;
  systemd.services.fprintd = { wantedBy = [ "multi-user.target" ]; serviceConfig.Type = "simple"; };
```

update packages by

```
sudo nixos-rebuild switch --upgrade-all
```

Error during build
```
error: builder for '/nix/store/q2sm307ivai0wd7qqwcjihn2w89430f6-libfprint-tod-1.90.7+git20210222+tod1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/bv67yayzjmk9wkpgg8imf7zpih8yg0pr-fprintd-tod-1.90.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hhs7kl9lg2j9s26hz0y8cpfcg0zqd88-libfprint-2-tod1-goodix-550a-0.0.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sg1v2z88nwni75bqknggdpzz7g8yj9gw-chfn.pam.drv' failed to build
copying path '/nix/store/dvm06pm6m6vnsm4kbf7l0lhvcpdl8lf4-qtwebchannel-5.15.16-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/cimf6fmymfaraf6f4pwwhzj60ki1s66i-srt-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/br9l4hfm2dpnqq9i1rq55js81f42a17r-svt-av1-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/px6vndh9qzpdcqc1iakc3gjs2f5mdjhc-stoken-0.93' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/nqh4ix44vi06plllz3453vpw7fh1g5yc-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lxc00m6rphk19r9gkrys5hv6kv4jbnzk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7gx6qd46l0bjh6xl73bzjayi7723a1q7-nixos-system-77a5a1-25.05beta767267.6607cf789e54.drv' failed to build

```




### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
log file attached to another section
```

### Additional context

[Text File.txt](https://github.com/user-attachments/files/19235594/Text.File.txt)

### System metadata

```
kcynk@77a5a1[~]: nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05beta764837.e3e32b642a31`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/389620
