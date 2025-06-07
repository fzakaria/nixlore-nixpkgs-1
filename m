From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Sat, 07 Jun 2025 09:25:36 +0000
Message-ID: <412675.c2952233314@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2952233314
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you've done this before as `nextcloud` user? Because otherwise you would've used the old `sudo` code-path which also cleans out all of the env (no `-E`).

I _think_ we could fix that by doing `-p Environment="$OC_PASS"` in the script, but this kinda depends on how many other variables are theoretically needed to be passed through. On top of that, I'm not a big fan of that approach anyways: the snippet above invites to forget about unsetting the env after that and every invocation down the road also knows about the password (so yeah, handling secrets via env is problematic).

cc @networkException @provokateurin for opinions.
