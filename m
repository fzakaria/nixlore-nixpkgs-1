From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Tue, 11 Mar 2025 05:03:00 +0000
Message-ID: <387642.c2712640371@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2712640371
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've written:

> Modules do not belong in /etc, they are not configuration data. Keep them in /lib in the packages.

So I found a way and moved them to `/run/current-system/sw/lib/dovecot/modules`.

> Your new changes change the paths the NixOS service uses for no reason, making packages added to environment.systemPackages be picked up as dovecot modules, and dovecot modules added via the service option be in /sw.

Dovecot modules are loaded only from the `/run/current-system/sw/lib/dovecot` directory, nothing extra is taken from it. In other operating systems use a similar location - `/usr/lib64/dovecot`.

> This essentially also makes the services.dovecot2.modules option redundant since all it does is add to environment.systemPackages.

Сould probably remove it too, and write to use `environment.defaultPackages`.
