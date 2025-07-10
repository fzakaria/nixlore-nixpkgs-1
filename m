From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Thu, 10 Jul 2025 03:37:15 +0000
Message-ID: <423642.c3055235461@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#issuecomment-3055235461
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that means run0 is enabled and working by default, which has its own connotations

Not really, IMO. Privilege escalation from the wheel group isn't something enabled by default in PolKit. It's something distros add because users expect `run0` and `pkexec` to work like `sudo`. That can easily be disabled, and `run0` would be a root-only utility.

> Run0 seems to have different cultural expectations since it directly guns for sudo, where systemd-run basically does the same thing but as systemd units.

My point is that from a technical standpoint, there is no difference between `systemd-run` and `run0`. If `run0` had an unauthenticated privilege escalation vulnerability, disabling it wouldn't do anything, since the vulnerability is in `systemd-run`. Disabling `run0` feels like a placebo and would lure people into a false sense of security.
