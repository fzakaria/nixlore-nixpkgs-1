From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: remove default systemd dependencies
Date: Wed, 31 Jan 2024 22:50:33 +0000
Message-ID: <284627.c1920121740@nixpkgs.nixlore.dev>
In-Reply-To: <284627@nixpkgs.nixlore.dev>
References: <284627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284627#issuecomment-1920121740
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there's a reason not to, I think this should still be ordered after `sysinit.target`.

I didn't find any reason not to, and there are some arguments for doing so, so I added an `After=sysinit.target` and `Wants=sysinit.target`. This also means it's now ordered after `local-fs.target`.

Regarding the conflict on `shutdown.target`: If I'm not mistaken, systemd's shutdown order is the reverse of the startup order. Hence ordering `nftables.service` before any network should also have the effect that the firewall is only deactivated after the network is shut down. Also note that this PR doesn't introduce the `Conflict=shutdown.target`and `Before=shutdown.target` dependencies. They are currently also present because they are default dependencies.
