From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprpaper: needs patch to remove hard-coded path to /bin/bash
Date: Thu, 06 Feb 2025 06:53:24 +0000
Message-ID: <379770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379770
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`hyprpaper` contains a function named `execAndGet()` which is used to execute a program using Bash and return the result. In this function, the path to bash is hard-coded as `/bin/bash`. See https://github.com/hyprwm/hyprpaper/blob/f827dc31978a8b99ec08755b61b094e817c16fc4/src/helpers/MiscFunctions.cpp#L17

The function is used to call `hyprctl splash`, see https://github.com/hyprwm/hyprpaper/blob/f827dc31978a8b99ec08755b61b094e817c16fc4/src/Hyprpaper.cpp#L582

The problem of course, is that `/bin/bash` doesn't exist on NixOS.

### Steps to reproduce

Using `strings` you can see the hard-coded path `/bin`
```
strings $(readlink $(which hyprpaper)) | grep bin
bind
/nix/store/qap69prdblhm5k4zkrqjk42zifyig2pb-glib-2.82.4/lib:/nix/store/ia4lwiczwhg206whjw5yfhfg3h2s4ks7-cairo-1.18.2/lib:/nix/store/4xgspf48g8ascxy1h99sqxlaa1lbddhn-file-5.46/lib:/nix/store/iyqa8fnpi961ca3mrj9k7gf25yl5mrw7-hyprlang-0.6.0/lib:/nix/store/rvlpzcdms824wjg8q31bdfvx35z6zf27-libglvnd-1.7.0/lib:/nix/store/min54ia8knrqvmq8xi6v6mqs3fydmhp2-harfbuzz-10.1.0/lib:/nix/store/w37y803wqd8lqilhy558ylb3gd78s5ak-pango-1.55.5/lib:/nix/store/1d6ln69plsmbfp6myvbkx4bf39mg8a47-wayland-1.23.1/lib:/nix/store/pb45zqap3pi45h5d0hizpvwvpdm9gzhd-hyprutils-0.5.0/lib:/nix/store/binhrg4lqw0a4kcg7pxqv5lswhqcg5kj-hyprgraphics-0.1.1/lib:/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib:/nix/store/ympvl87gx4f4pj66a3533g7zwp83bmhi-gcc-14-20241116-lib/lib
/bin/basB
bind
bind@GLIBC_2.2.5
```


### Expected behaviour

The path to Bash in the executable should point to the Nix store.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250129.313db6c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/4pdy1szkgvn0zcjd5b5501mxfxb50q5g-source`



### Notify maintainers

@donovanglover
@fufexan
@johnrtitor
@khaneliman
@NotAShelf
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379770
