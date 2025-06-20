From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: caddy webserver uses http for virtual hosts
Date: Fri, 20 Jun 2025 00:27:13 +0000
Message-ID: <416993.c2989473646@nixpkgs.nixlore.dev>
In-Reply-To: <416993@nixpkgs.nixlore.dev>
References: <416993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416993#issuecomment-2989473646
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the exact solution I would have suggested.

Caddy handles SSL certs 'automatically'. If the virtualhost is a local or IP address the cert is self signed.
Obviously won't be verified without the root CA installed, but at least it will be HTTPS.

For public domains you can easily configure the caddy virtualhost for DNS challenges so we don't have to worry about writable dirs for HTTP challenges.

This does require the use of caddy with plugins for the `dns.providers`
(This would be up to the user to configure on a per server basis)

- https://caddyserver.com/docs/automatic-https#dns-challenge

I do think DNS challenges are the easiest method anyway, especially on NixOS
