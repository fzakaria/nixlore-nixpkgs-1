From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 23 Jan 2024 15:26:49 +0000
Message-ID: <270727.c1906287004@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1906287004
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/var/lib/nixos/uid-map` crucially remembered _old_ users, so uids of `users.users` users would not be reused by other service users in the future. Many modules in nixos use `users.users` to create the user for the service, and which ones are enabled could vary greatly across generations.

So we need some stub users to take up these holes to stop `sysusers` from reusing them.

>  It's also nice that such services regain their old uids and not some new one.

This can be done by creating marker files owned by them (`/var/nix/nixos/uid/<username>`), then specifying that path as ID field in `sysusers.d`.

> I don't believe old users are preserved in `/etc/passwd` so the uid-map filled an important role also on systems with mutable `/etc`

`sysusers` never removes users, so not actually a problem when `/etc/passwd` is preserved between reboots.
