From: "LukeCarrier" <LukeCarrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: pass user fonts and icons
Date: Sat, 01 Mar 2025 17:24:04 +0000
Message-ID: <355523.c2692327968@nixpkgs.nixlore.dev>
In-Reply-To: <355523@nixpkgs.nixlore.dev>
References: <355523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355523#issuecomment-2692327968
X-GitHub-Login: LukeCarrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disagreement isn't "hostility", it's just an opinion that this is not the solution.

Maybe I misread, but the language in which you communicated your objections struck me as unnecessarily emotive. Your comments on their original form are not actionable.
 
> Rebasing also shouldn't be necessary unless there's merge conflicts (I didn't see any `merge-conflict` label).

It is if you dogfood the patch and regularly update your system.

> Anyway, my prior comment was pointing towards something like using a portal implementation (let's say, `xdg-desktop-portal-gnome`) that implements a settings portal, which thereby allows using its own settings (e.g. the `dconf`-based gsettings backend if this portal is used).

Right, but this already works. The problem is not matching the configuration, but that since flatpak apps run with sandboxed access to the host filesystem we need to ensure bubblewrap makes these paths available to the sandbox. I think you misunderstand the problem being solved here and I'd encourage you to actually test the behaviours you're concerned about before leaving firmly negative comments against a diff.

For anyone else bitten by this it's easier to just add a global override allowing read-only access to `/nix/store`. I still think this is inferior to the solution I propose here though.
