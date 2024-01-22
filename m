From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Mon, 22 Jan 2024 23:04:25 +0000
Message-ID: <270727.c1904984600@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1904984600
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var/lib/nixos/uid-map` crucially remembered _old_ users, so uids of `users.users` users would not be reused by other service users in the future. Many modules in nixos use `users.users` to create the user for the service, and which ones are enabled could vary greatly across generations. It's also nice that such services regain their old uids and not some new one.

I don't believe old users are preserved in `/etc/passwd` so the uid-map filled an important role also on systems with mutable `/etc`
