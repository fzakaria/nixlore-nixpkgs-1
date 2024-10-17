From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 17 Oct 2024 02:59:10 +0000
Message-ID: <326372.rc1804039669@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1803420566@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1803420566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1804039669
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

@pyrox0 Ah, `--api-bind-ip` was only merged last week and is part of [v8.12.0](https://github.com/gotenberg/gotenberg/releases/tag/v8.12.0), we don't have that version yet:

* https://github.com/gotenberg/gotenberg/pull/1010
