From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Mon, 16 Sep 2024 14:41:11 +0000
Message-ID: <339310.c2353122321@nixpkgs.nixlore.dev>
In-Reply-To: <339310@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#issuecomment-2353122321
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though better than the status quo (previously cgroups feature didn’t really work at all) this is not great.

it would be better if nix-daemon would create cgroups (scopes) using the systemd dbus api in a dedicated slice. Instead of managing cgroups itself. (Easiest way would be if we wrap each build in a systemd-run command)

problem now is that we can only configure cgroups settings like limits and systemd-oomd on cgroups managed by systemd. In practise this means we can only configure settings on nix-daemon.service

this means that it’s possible that nix-daemon itself gets OOM killed if one of it builds are the one causing memory pressure. Which is obviously not desired.
