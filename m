From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Sun, 26 May 2024 20:37:11 +0000
Message-ID: <312472.c2132388937@nixpkgs.nixlore.dev>
In-Reply-To: <312472@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#issuecomment-2132388937
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco for systemd.network, the structure has pretty much always been a direct mapping to how the .ini files look like, no? (Sure, with a few modifications such as using lists for sections that can appear multiple times).

I don't expect much to happen there given what the options are for. Also, I don't know anyone who likes the way this is currently structured and the usually recommended "workaround" is using "extraConfig" which is IMHO worse since it doesn't have any eval-time validation, so I'd strongly prefer my solution over the current state.
