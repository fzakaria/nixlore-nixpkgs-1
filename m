From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] srcOnly: Some improvements
Date: Tue, 08 Oct 2024 20:31:22 +0000
Message-ID: <345198.c2400765761@nixpkgs.nixlore.dev>
In-Reply-To: <345198@nixpkgs.nixlore.dev>
References: <345198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345198#issuecomment-2400765761
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have any derivations I can include as nixos tests?

As all wrappers failed in `nixos/modules/security/wrappers/default.nix` I would expect any existing test that exercises it to fail. Otherwise merely wrapping `glibc` should be enough:

```
# master: ok
$ nix build --impure --expr 'with import ./. {}; srcOnly glibc'

# staging (unfixed): fail
$ nix build --impure --expr 'with import ./. {}; srcOnly glibc'
error: builder for '/nix/store/vzhwaql5m22555lp017p289ybaiz5nns-glibc-2.40-36-source.drv' failed to produce output path for output 'bin' at '/nix/store/vzhwaql5m22555lp017p289ybaiz5nns-glibc-2.40-36-source.drv.chroot/root/nix/store/jw57377nvnn124wabps40kiqamnri1b2-glibc-2.40-36-source-bin'
```
