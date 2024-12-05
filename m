From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 15:42:31 +0000
Message-ID: <353651.rc1871615689@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871612677@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871612677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871615689
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +            default = "";
> +            example = "example.com";
> +            description = "The server_name is the name of this server. It is used as a suffix for user # and room ids.";
> +          };
> +          global.address = lib.mkOption {
> +            type = lib.types.nullOr (
> +              lib.types.oneOf [
> +                lib.types.nonEmptyStr

I was following the config types conduwuit accepts, which is either a string literal or a list of strings, or not specifying at all (in our case, `null`). I'm fine with going with list-only if @girlbossceo has no objections.
