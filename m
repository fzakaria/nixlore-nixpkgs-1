From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: breaking changes between version 5.21.0 and 6.0.1
Date: Sun, 01 Sep 2024 21:56:34 +0000
Message-ID: <338793.c2323510770@nixpkgs.nixlore.dev>
In-Reply-To: <338793@nixpkgs.nixlore.dev>
References: <338793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338793#issuecomment-2323510770
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the important config, thanks. So you're using `lxd`, which confusingly uses the `lxc` command as a client. You appear to be running the `lxc` command from the `lxc` package, and *not* the one from the `lxd` package which you probably want.

Do you include `lxc` in your `environment.systemPackages` somewhere else, or perhaps mistakenly enable `virtualisation.lxc` (not needed for lxd) ? [That's not done](https://github.com/NixOS/nixpkgs/blob/fd9bfea989098bb9f05670e189f452e17f254007/nixos/modules/virtualisation/lxd.nix#L146) by `virtualisation.lxd` so it's ending up in your path somehow.

You can probably work around it for now by running lxd's `lxc` client directly from the store, but obviously you'd want to fix the path.
