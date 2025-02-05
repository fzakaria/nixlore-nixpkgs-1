From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: client display wrong time, not picking up correct timezone
Date: Wed, 05 Feb 2025 14:09:26 +0000
Message-ID: <379623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379623
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Steam client is not picking up correct timezone and display wrong time.

### Steps to reproduce

set `time.timeZone = "Asia/Shanghai";` and open Steam, time display is wrong.

There was an ancient fix PR https://github.com/NixOS/nixpkgs/pull/44602 seems related to this, however I can see the hack is gone in latest Steam package.

I tried add to that piece of code into Steam override, which no longer works it seems.
```
steam.override {
  extraProfile = ''
    if [ -z ''${TZ+x} ]; then
      new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
      if [ $? -eq 0 ]; then
        export TZ="$new_TZ"
      fi
    fi
   '';
}
```
However if I just hard code TZ into Steam like below, time display is fixed with correct timezone again.
```
steam.override {
  extraEnv = { TZ = "Asia/Shanghai"; };
}
```
Unsure what's going on, there's a regression caused since NixOS upgrade and time display used to be correct on NixOS Steam.

related: https://github.com/NixOS/nixpkgs/pull/44602 https://github.com/NixOS/nixpkgs/issues/338266 https://github.com/NixOS/nixpkgs/issues/279893 https://github.com/Jovian-Experiments/Jovian-NixOS/issues/128
https://github.com/NixOS/nixpkgs/pull/183874

### Expected behaviour

time in Steam displayed correctly with timezone set

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20250203.c6e957d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
```
### Notify maintainers
@atemu
@k900
@mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379623
