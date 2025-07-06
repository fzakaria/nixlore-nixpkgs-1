From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Sun, 06 Jul 2025 13:10:15 +0000
Message-ID: <422897.c3041473606@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3041473606
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, here's the thing, there are two servers involved: one phpfpm that exposes Nextcloud on a UNIX socket (`/run/phpfpm/nextcloud.sock`) and a reverse-proxy in front that listens on port 443/80 and for that, 80/443 are in fact a reasonable default.

Right now, the module is strongly dependent on having an nginx in front to expose assets etc., so I don't see a particular reason to be able to change the UNIX socket to a TCP port.

For nginx, if you think this is what you want, there's the `listen` option that @provokateurin just linked.

I don't think there's anything that needs to be changed in the Nextcloud module.
