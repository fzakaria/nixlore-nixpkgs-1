From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Tue, 03 Dec 2024 12:12:51 +0000
Message-ID: <330751.c2514396367@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2514396367
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 8e1442adb28858e61d893f943f844d0ce688f2e6 `Add return value to runPhase bash function in stdenv` broke `systemdMiniman` in `staging` as:

```
$ nix build --no-link -f. -L systemdMinimal
...
systemd-minimal> Found ninja-1.12.1 at /nix/store/6bmi344xip8d8cp8llbn31w0m0i7v9xr-ninja-1.12.1/bin/ninja
systemd-minimal> mesonConfigurePhase: enabled\ parallel\ building
systemd-minimal> substituteStream() in derivation systemd-minimal-256.8: WARNING: pattern SYSTEMD_CGROUP_AGENTS_PATH doesn't match anything in file 'config.h'
```
