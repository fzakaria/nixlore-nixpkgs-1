From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 16:52:21 +0000
Message-ID: <278454.rc1473151732@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1473151732
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,82 @@
> [...]
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 9000;
> +      description = "Port on which to serve the Mealie service.";
> +    };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrs;

This isn't critical but note that RFC42 includes a more specific type for freeform options:

https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1
