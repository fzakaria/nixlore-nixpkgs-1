From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix switch inside a path symlinked to nix store
Date: Mon, 16 Jun 2025 10:22:41 +0000
Message-ID: <417191.c2975988486@nixpkgs.nixlore.dev>
In-Reply-To: <417191@nixpkgs.nixlore.dev>
References: <417191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417191#issuecomment-2975988486
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Running the commands in a temp dir or `/` seems prone to error due to needing to convert relative flake urls to absolute in every case where a flake url can somehow be related to the pwd. I doubt you'd get all the cases correct.
- Validating that the path looks roughly like a nixos generation seems like a decent thing to do anyway, even if only to deal with cases where people exposed strange things under `nixosConfigurations` in their flake while flailing around trying to understand flakes or just poking things to see what happens. More effort than a simple reversion, though.
- Yet another alternative would be to fix the systemd-boot menu builder (and any others affected) to fail gracefully when given weird generations. Also more effort than a reversion... and also probably a good idea regardless.
