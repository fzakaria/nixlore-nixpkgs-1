From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 17:17:56 +0000
Message-ID: <423642.c3053414476@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#issuecomment-3053414476
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I feel like we should take the first step towards replacing `sudo` with `run0` for all NixOS hosts.

We would need to:
1. Have `run0` in the default `systemd` derivation and properly configured with the PAM module if `polkit` is enabled (which it should be enabled by default)
2. Disable `sudo` by default.

Some considerations:
1. I personally believe it is pointless to have an option to disable `run0`. `systemd-run` is what actually enables privilege escalation and removing it would gut `systemd`.
1. If we **must** include an option for disabling `run0`'s PAM configuration, option `2b` in your post is the way to go. Upstream clearly doesn't want us shipping systemd without that PAM configuration for `run0`, so if we must go against their wishes, then the least we can do is add an user-friendly message for the user.
1. I don't like the idea of shipping any `systemd` without `run0`. It feels completely opinionated and unnecessary, since everything that `run0` does can be done by `systemd-run`.
