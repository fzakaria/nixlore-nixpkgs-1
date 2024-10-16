From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 16 Oct 2024 16:10:37 +0000
Message-ID: <326372.rc1803420566@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1803420566
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,258 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.services.gotenberg;
> +
> +  args =
> +    [
> +      "--api-port=${toString cfg.port}"

This should also use `--api-bind-ip=127.0.0.1` by default (configurable with an option).

The upstream default is to listen on all interfaces (`0.0.0.0`, see https://gotenberg.dev/docs/configuration), which is not a good safe default.

In general NixOS makes all services default to listen to localhost, and then the user can change it if desired: https://github.com/NixOS/nixpkgs/issues/100192#issuecomment-706633913

For a typical deployment of e.g. `paperless-ng`, it would also be very appropriate to listen to `localhost` only. The related `tika` service already does that right.
