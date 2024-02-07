From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] nixos.gitlab: loosen the coupling of gitlab services to postgresql and redis
Date: Wed, 07 Feb 2024 23:40:11 +0000
Message-ID: <287039.c1933120528@nixpkgs.nixlore.dev>
In-Reply-To: <287039@nixpkgs.nixlore.dev>
References: <287039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287039#issuecomment-1933120528
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass for me, /nix/store/v4y40ibz60zpg0kp7xc4zpva7v7hxgb6-vm-test-run-gitlab.

Regarding backport compatibility, I acknowledge there is a sloght behaviour change that might possibly affect some monitoring choices (disclaimer: citing from memory):
When a local postgresql had restarted, it pulled down gitlab and resulted in in a 502 Bad Gatewas error behind a reverse proxy.
Now, gitlab itself stays active but cannot communicate with the db for a short period, throwing a generic 500 response code.

The question is whether that was a stable behavioural contract which we shall not break within a release cycle. I vote for no, as in most cases we even reduce the overall gitlab downtime due to postgresql alone restarting quicker than gitlab.
