From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sstp: fix server certificate verification
Date: Sun, 06 Apr 2025 03:40:53 +0000
Message-ID: <395241.r2745030296@nixpkgs.nixlore.dev>
In-Reply-To: <395241@nixpkgs.nixlore.dev>
References: <395241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395241#pullrequestreview-2745030296
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that the issue said this works, but this is a terrible idea to put into a package. It'll prevent anyone from using custom certificate bundles, which is extremely common in enterprise environments, which is where `sstpc` is mostly used.

This is unfortunately one of the moments where there's nothing we can do about this short of patching the upstream code ourselves; those who use this software will need to point to a valid CA certificate themselves. (In similar situations, there' usually some environment variable or config file we can use to introduce a *default*, but it doesn't look like `sstpc` has anything of the sort.)

I've left review comments for educational purposes for your future PRs, but this can't be merged.
