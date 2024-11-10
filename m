From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: avoid restarts and reload whenever possible
Date: Sun, 10 Nov 2024 20:11:56 +0000
Message-ID: <349604.c2466896017@nixpkgs.nixlore.dev>
In-Reply-To: <349604@nixpkgs.nixlore.dev>
References: <349604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349604#issuecomment-2466896017
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just thought of a nasty edge case with the ACME certs which makes it necessary for nginx to restart when new SSL vhosts are added. Here's the scenario:

- Nginx is initially configured with 1 vhost + cert, and starts
- A new vhost + cert is added in configuration.
- Configuration switch occurs, and reloading nginx fails.

The reload fails because the selfsigned certs are not guaranteed to exist when nginx tries to read them after a config reload. Due to systemd + config switch script limitations, we have no way of delaying the reload until self signed completes. We _can_ guarantee this in the case of a restart as we do today using systemd unit dependencies + ordering.

Note however, this may not be as bad as it sounds for nginx. If a wildcard certificate is used, then adding a new vhost with `useACMEHost` specified appropriately, the unit dependencies don't get changed (assuming one already existed configured as such), and thus a reload is safe.
