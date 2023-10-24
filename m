From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 21:17:50 +0000
Message-ID: <263188.rc1370822381@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1370759570@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1370759570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370822381
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +    address = mkOption {
> +      type = with types; nullOr str;
> +      default = null;
> +      description = lib.mdDoc ''
> +        The address to start the web application on.  Must be a valid IPv4 or
> +        IPv6 address.
> +      '';
> +    };

I've added the upstream defaults to `port` and `address`.

The other options don't have defaults.  If you don't set them, then the Erlang node doesn't have distribution enabled.  I don't think we need to document this here because anyone who wants a distributed node will recognize what these options are.
