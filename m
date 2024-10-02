From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: fix programs not found error in scripts
Date: Wed, 02 Oct 2024 07:50:26 +0000
Message-ID: <345841.r2342100212@nixpkgs.nixlore.dev>
In-Reply-To: <345841@nixpkgs.nixlore.dev>
References: <345841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345841#pullrequestreview-2342100212
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If your actual `PATH` variable is not being imported into your systemd user environment, then you didn't configure your session correctly.

I personally would recommend setting up [uwsm](https://github.com/Vladimir-csp/uwsm) to start (and end) your session. It will import variables into systemd user environment (among many other useful things) and also clean them up once your session ends.

See https://search.nixos.org/options?channel=unstable&query=programs.uwsm

Feel free to take inspiration from my setup: 
https://codeberg.org/Scrumplex/flake/commit/8d9786b6408e237badb6898c6ad51b5b2973c28b and https://codeberg.org/Scrumplex/flake/commit/5bb9536755a1a0e500a6ccce843fb3cb561b93c9
