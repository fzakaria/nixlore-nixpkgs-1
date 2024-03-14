From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 14 Mar 2024 15:04:44 +0000
Message-ID: <287236.rc1525042426@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1525014728@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1525014728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1525042426
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,504 @@
> [...]
> +                    WgPort = config.port;
> +                  }
> +                '';
> +                description = ''
> +                  Additional configuration that exists before the first start and
> +                  later overrides the existing values in `config.json`.
> +
> +                  WARNING: this is not an upstream feature, see below for details.

The only valid way of configuring netbird is currently via environment variables or cli options.The `config.json` is not a config, but a state file and it's expected to be modified only by netbird itself. If we expose a footgun it should be marked as such.
