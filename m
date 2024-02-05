From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 16:13:45 +0000
Message-ID: <285660.c1927353077@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1927353077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it would be best if we could write to `PenTabletrc` separately

At this point I'm not even sure what this file is used for. If it is used instead of `config.xml` and its presence actually means pentablet stops rewriting `config.xml` then, well, it may still be worth investigating, writing a wrapper that would create (if not present) a `$HOME/.config/PenTabletrc` file is probably the better solution, but that would mean we'd still have to go back to `buildFHSEnv` which feels sub-optimal at this point (to me at least). Having a separate wrapper means it becomes more complicated to change the `xppen(-unwrapped)` package (because udev rules duh), the only decent way of doing that in case of `buildFHSEnv` would be writing an overlay, no decent `.override` that applies to both `xppen` and `xppen-unwrapped` for you. But if I copy udev rules to the wrapper store object (which I'm not even sure if you can do easily) that would be just redundancy idk don't like it either.
