From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities: remove package duplication
Date: Tue, 30 Jul 2024 18:33:27 +0000
Message-ID: <330960.c2258965860@nixpkgs.nixlore.dev>
In-Reply-To: <330960@nixpkgs.nixlore.dev>
References: <330960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330960#issuecomment-2258965860
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Super small nit.

https://github.com/neocities/neocities-ruby is both a cli and a library. It's currently not depended-on by anything in nixpkgs, but if it were, I'd prefer the `neocities` name. By virtue of adding `neocities` to `aliases.nix`, rather than `neocities-cli`, if another package in nixpkgs wants to depend on it, they have to use the `neocities-cli` name.

So I'd be in favor of moving the `neocities-cli` derivation over to `pkgs/by-name/ne/neocities` and making the `-cli` name the alias.
