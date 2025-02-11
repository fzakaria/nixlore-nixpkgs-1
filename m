From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Tue, 11 Feb 2025 15:17:20 +0000
Message-ID: <380991.c2651128642@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#issuecomment-2651128642
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This affects Vesktop as well as any other app which is built using Electron 34.

Essentially all the packages listed in https://github.com/NixOS/nixpkgs/pull/376770#issuecomment-2628371609 then.

> As I mentioned in the Obsidian issue, probably the principled thing to do here is to either backport the Chromium patch fixing this issue, or do a system-wide revert of the default Electron version to Electron 33.

We have the infrastructure in nixpkgs to build electron from source. FWIW electron_32 and electron_33 are built from source.
For electron_34 we decided against source builds for now, given the current electron maintainer situation and electron being security critical and thus requiring very timely updates. See https://github.com/NixOS/nixpkgs/pull/376770#pullrequestreview-2574361682 for some more context on this.

In chromium, we already carry a patch for the page size issues on aarch64-linux for chromium M132+ since #365364.

https://github.com/NixOS/nixpkgs/blob/67064090eb48d4da58c440b112572f5b8f25fe08/pkgs/applications/networking/browsers/chromium/common.nix#L510-L525

A source build of electron_34 would inherit that automatically.

So this is all a bit sad.

@waltmck can you check whether passing `--js-flags=--no-decommit-pooled-pages`[^1][^2] to `vesktop` or any other affected package fixes this for you? In which case we could add that to our electron binary wrapper and unblock all of the packages instead.

Thank you for your time :)

[^1]: https://github.com/NixOS/nixpkgs/pull/365364#issuecomment-2564288160
[^2]: https://github.com/tpwrules/nixos-apple-silicon/pull/259
