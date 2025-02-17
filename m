From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:45:51 +0000
Message-ID: <374647.rc1958832671@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958743801@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958743801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958832671
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/relay.nix b/nixos/modules/services/networking/firezone/relay.nix
> @@ -0,0 +1,202 @@
> [...]
> +          This file will be passed via systemd credentials, it should only be accessible
> +          by the root user.
> +        '';
> +      };
> +
> +      logLevel = mkOption {
> +        type = types.str;
> +        default = "firezone_relay=info,firezone_tunnel=info,connlib_shared=info,tunnel_state=info,phoenix_channel=info,snownet=info,str0m=info,warn";

Oh I thought this was intended, Firezone suggests this value in the UI: https://github.com/firezone/firezone/blob/33c707dbf6a7d07a053702e572983d5c1ebeacd4/elixir/apps/web/lib/web/live/relay_groups/new_token.ex#L238-L246

I've changed it to `info`, thanks :)
