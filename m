From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sstp: server certificate verification fails
Date: Sun, 06 Apr 2025 17:12:17 +0000
Message-ID: <395206.c2781517112@nixpkgs.nixlore.dev>
In-Reply-To: <395206@nixpkgs.nixlore.dev>
References: <395206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395206#issuecomment-2781517112
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair enough, though the patching that we need to do is pretty involved, and would need to be merged upstream instead of us carrying around a massive C patch file. There are several ways to go about this, and none of them are worth it when a simple flag works. We could, in order of how likely I think it is for a patch to be accepted,
1. Add a new compilation option to set a default cert path.
2. Add an environment variable that can be overridden by the flag.
3. Allow for multiple instances of the --ca-path flag, with later instances taking precedence.
