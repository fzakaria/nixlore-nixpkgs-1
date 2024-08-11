From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Added option to disable the Wayland wrapper
Date: Sun, 11 Aug 2024 15:56:48 +0000
Message-ID: <333906.c2282804242@nixpkgs.nixlore.dev>
In-Reply-To: <333906@nixpkgs.nixlore.dev>
References: <333906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333906#issuecomment-2282804242
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read the Contributing.md guide, could you please expand on what you mean my "conventional commits"?

[This](https://www.conventionalcommits.org/en/v1.0.0/) is conventional commits. We don't use those. Our conventions are described [here instead](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

> running in xwayland fixed my issue.

You can use `NIXOS_OZONE_WL= anytype` to provide the exact same effect as this PR would (with wayland support off), which was mentioned in the issue that you linked to. Or just don't set `NIXOS_OZONE_WL` in your config in the first place, since Ozone Wayland is broken anyway. That's literally why the envvar exists, to opt in/out of using Ozone Wayland, so adding this `enableWayland` option is redundant (and causes an entire package rebuild for no reason if changed).
