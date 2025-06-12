From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zrepl: Improve tests
Date: Thu, 12 Jun 2025 14:37:52 +0000
Message-ID: <416118.rc2142949715@nixpkgs.nixlore.dev>
In-Reply-To: <416118.patch.638634668df9@nixpkgs.nixlore.dev>
References: <416118@nixpkgs.nixlore.dev> <416118.patch.638634668df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416118#discussion_r2142949715
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zrepl.nix b/nixos/tests/zrepl.nix
> @@ -1,76 +1,179 @@
> [...]
> +
> +                  serve = {
> +                    type = "tcp";
> +                    listen = ":8888";
> +
> +                    clients = {
> +                      "${nodes.target.config.networking.primaryIPAddress}" = "${nodes.target.config.networking.hostName}";
> +                      "${nodes.target.config.networking.primaryIPv6Address}" = "${nodes.target.config.networking.hostName

Oh, maybe it's from up here instead oops
