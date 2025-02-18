From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse-auto-compressor: init
Date: Tue, 18 Feb 2025 20:28:31 +0000
Message-ID: <383168.rc1960548156@nixpkgs.nixlore.dev>
In-Reply-To: <383168.r2624874300@nixpkgs.nixlore.dev>
References: <383168@nixpkgs.nixlore.dev> <383168.r2624874300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383168#discussion_r1960548156
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-synapse-state-compress.nix b/nixos/modules/services/matrix/rust-synapse-state-compress.nix
> @@ -0,0 +1,109 @@
> [...]
> +        default = "@weekly";
> +        type = types.either types.str (types.listOf type.str);
> +        description = "":
> +      };
> +    };
> +  };
> +
> +  services.synapse-auto-compressor = {

this will be interpreted as `config.services.synapse-auto-compressor` because services is at the upper most level, but you are including option declarations in this block which is invalid because they belong in `options`
