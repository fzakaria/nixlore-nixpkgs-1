From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-desktop: 5.15.2 -> 5.15.3
Date: Tue, 10 Jun 2025 10:59:00 +0000
Message-ID: <415423.c2958701722@nixpkgs.nixlore.dev>
In-Reply-To: <415423@nixpkgs.nixlore.dev>
References: <415423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415423#issuecomment-2958701722
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's 👌🏻 but building all the clients for nixpkgs-review is rough..

I build the `telegram-desktop` every time before submitting a PR. Hope that's enough WRT to these updates. I wonder why these rebuilds get triggered when I don't touch the forks... Could it be:
1. Forks depend on wrapper
2. Wrapper depends on `telegram-desktop-unwrapped`
3. Hence forks need to be rebuilt, even though they override `unwrapped`

But in that case I'd say that it would be better to just decouple the forks from the `telegram-desktop`, because after a rebuild nothing really changes...
