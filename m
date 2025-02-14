From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam / steam-run: programs run with steam-run cannot access steam game's tmp files
Date: Fri, 14 Feb 2025 02:25:19 +0000
Message-ID: <381923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381923
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Currently, steam and steam-run are using separate FHSEnvs, both with `privateTmp = true;`, and as such an application run with `steam-run` can't access the /tmp directory of something launched through steam.

This breaks applications that need to communicate directly with a game. In my case, I need to run Teamspeak (in proton, if it matters) and have it connect to Arma 3 (also running in proton), which it does using something that ends up in `/tmp`. (if I set `privateTmp = false;` in the steam package, everything works as expected, although as far as I can tell the easiest way to do this is overlaying a patched version of nixpkgs, because #341219 removed the override for `privateTmp`)

### Steps to reproduce

1. ` echo "test" | steam-run tee /tmp/steamenvtesting`
2. put `cat /tmp/steamenvtesting # %command%` in the launch options of a game, hit play, and check console (or log file at `~/.local/share/Steam/logs/console-linux.txt` for the output `[2025-02-13 15:33:53] cat: /tmp/steamenvtesting: No such file or directory`

### Expected behaviour

output in steam log would ideally be `[2025-02-13 15:36:07] test`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 24.11 (Vicuna), 24.11.20250210.44534bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/z88hhaq46sdqzkm0zas1sn284h7w87k9-source`

### Notify maintainers

@K900 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381923
