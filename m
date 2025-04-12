From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: 3.4.0 -> 3.4.1
Date: Sat, 12 Apr 2025 08:09:19 +0000
Message-ID: <397880.r2762111234@nixpkgs.nixlore.dev>
In-Reply-To: <397880@nixpkgs.nixlore.dev>
References: <397880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397880#pullrequestreview-2762111234
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/f675531bc7e6657c10a18b565cfebd8aa9e24c14/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

##### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397880`

---
###### `x86_64-linux`

  :white_check_mark: 2 packages built:

- htop
- vimPlugins.openscad-nvim

##### Possible improvements

The license isn't correct.  According to https://github.com/htop-dev/htop/blob/3.4.1/README.md#license it should be `gpl2Plus`:

> GNU General Public License, version 2 (GPL-2.0) or, at your option, any later version.

That's probably not fatal (technically, or even legally), but the [review guidelines](https://github.com/NixOS/nixpkgs/tree/f675531bc7e6657c10a18b565cfebd8aa9e24c14/pkgs#package-updates) explicitly ask to watch out for the license.

##### Comments

Quick test (after cherry-picking onto [current [`nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/f675531bc7e6657c10a18b565cfebd8aa9e24c14)): looks nice! Tested some columns, like `CGROUP` and `DISK R/W`, also meters like `PSI` meters and disk/network activity, and battery level.

Aside from the license mismatch, I approve!
