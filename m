From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: marked as broken on 32-bit systems
Date: Tue, 04 Mar 2025 09:22:33 +0000
Message-ID: <386961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386961
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I was quite surprised to see that Firefox is apparently marked as broken in both stable and master.

I tried to check in hydra.nixos.org but I get a 403 error https://github.com/NixOS/infra/issues/636

### Steps to reproduce

```
$ nix run nixpkgs#firefox --extra-experimental-features nix-command --extra-experimental-features flakes
or
$ nix run github:NixOs/nixpkgs#firefox --extra-experimental-features nix-command --extra-experimental-features flakes
```


### Expected behaviour

Should run.

### Screenshots

_No response_

### Relevant log output

```console
$ nix run nixpkgs#firefox --extra-experimental-features nix-command --extra-experimental-features flakes
[19.0/43.8 MiB DL] downloading 'https://github.com/NixOS/nixpkgs/archive/02032da4af073d0f6110540c8677f16d4be0117f.tar.gz'
error: Package ‘firefox-135.0.1’ in /nix/store/crrwsv142k1vkwdba7q26y73760n4bll-source/pkgs/applications/networking/browsers/firefox/wrapper.nix:476 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
$ nix run github:NixOs/nixpkgs#firefox --extra-experimental-features nix-command --extra-experimental-features flakes 
[31.7/0.0 MiB DL] downloading 'https://github.com/NixOs/nixpkgs/archive/5aeeed52dfcf14c2021628cce169da8d6a6f5e41.tar.gz'
[31.8/0.0 MiB DL] downloading 'https://github.com/NixOs/nixpkgs/archive/5aeeed52dfcf14c2021628cce169da8d6a6f5e41.tar.gz'
error: Package ‘firefox-135.0.1’ in /nix/store/6hrrqf95dr6kix6ym9kgy842my0mlb5b-source/pkgs/applications/networking/browsers/firefox/wrapper.nix:476 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Additional context

_No response_

### System metadata

 - system: `"i686-linux"`
 - host os: `Linux 4.4.0-148-generic, Ubuntu, 14.04.6 LTS, Trusty Tahr, nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(me): `"nixos2111-21.11.337975.eabc3821918, nixpkgs-23.05pre476152.2362848adf8"`
 - nixpkgs: `/home/me/.nix-defexpr/channels/nixpkgs`

(this system is quite outdated, but I use flake to benefit from the latest version of firefox so this should not be relevant)


### Notify maintainers

@lovesegfault 

@mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386961
