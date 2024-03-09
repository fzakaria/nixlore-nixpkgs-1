From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Sat, 09 Mar 2024 09:06:50 +0000
Message-ID: <291346.c1986801444@nixpkgs.nixlore.dev>
In-Reply-To: <291346@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#issuecomment-1986801444
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I went ahead and added the module, tests and version bump.
Hopefully it doesn't require a lot of work for the review :pray:

The module has be basic options defined and as the application evolves I think that using `extraArgs` and `envFile` will avoid the need to update it frequently.
The test case ensures that a simple `enable = true;` works and another one with most of the options set does too.

Upstream doesn't create the space directory automatically but the module does, if it's under `/var/lib/` then systemd `StateDirectory` takes care, if not, it executes `mkdir -p`, I don't think that it would hurt to create it.

I have ran nixpkgs-review after the changes:

Result of `nixpkgs-review pr 291346` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- silverbullet
