From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: add simple listen.host setting, add example
Date: Sun, 02 Mar 2025 06:47:23 +0000
Message-ID: <386318.rc1976553925@nixpkgs.nixlore.dev>
In-Reply-To: <386318.rc1976552642@nixpkgs.nixlore.dev>
References: <386318@nixpkgs.nixlore.dev> <386318.rc1976552642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386318#discussion_r1976553925
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -278,6 +284,16 @@ in
> [...]
>  
> +      defaultListenHost = mkOption {
> +        type = types.nullOr types.nonEmptyStr;
> +        default = null;
> +        example = "0.0.0.0";
> +        description = ''
> +          Adds this to all listen.host blocks by default. Useful for using
> +          `0.0.0.0` to expose all virtual hosts to the internet.

Ugh. Normally `::` binds on both v4 and V6, but maybe `[::]` might be needed. It would help a lot to link to the docs of the directive we're setting here.
