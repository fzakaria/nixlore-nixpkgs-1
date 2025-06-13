From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Add passthru.updateScript
Date: Fri, 13 Jun 2025 17:07:26 +0000
Message-ID: <416072.c2970988936@nixpkgs.nixlore.dev>
In-Reply-To: <416072@nixpkgs.nixlore.dev>
References: <416072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416072#issuecomment-2970988936
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks better, i can call the updater from `nix-update` now and can build again.
> 
> Huh. I didn't push any changes that'll fix `nix-update` though. I wonder if it was the stderr output due to forgotten `set -x`.

>    error: unsupported architecture x86-64

It was the unsupported architecture issue. There's still an issue with `--commit` not working for `nix-update` because it defaults to running a diff against `linux.nix` or `darwin.nix` instead of `sources.json` but, I can figure that out later if I'm interested enough. The `nixpkgs-update` or `update.nix` call is more important for auto updates.
