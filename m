From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix switch inside a path symlinked to nix store
Date: Mon, 16 Jun 2025 12:17:27 +0000
Message-ID: <417191.c2976435379@nixpkgs.nixlore.dev>
In-Reply-To: <417191@nixpkgs.nixlore.dev>
References: <417191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417191#issuecomment-2976435379
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, I would much prefer to revert this change first to avoid causing more issues and I am still not completely clear the benefits of this change (I understand that it has some difference in behavior from `nixos-rebuild repl` and `nixos-rebuild switch`, but I don't think lots of people use `nixos-rebuild repl` to that to matter anyway).

Also reverting this change matches the behavior of old `nixos-rebuild` that for the last 4 years at least didn't seem to cause any further issue.

Just checking for the bootspec files or anything else will still cause the bad behavior of `nixos-rebuild switch` just randomly failing inside some directories, the only change is that it will not break the whole system. I would prefer to make sure that `nixos-rebuild` always works.
