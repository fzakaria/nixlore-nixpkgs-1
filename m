From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: add simple listen.host setting, add example
Date: Sun, 02 Mar 2025 10:48:40 +0000
Message-ID: <386318.rc1976596736@nixpkgs.nixlore.dev>
In-Reply-To: <386318.rc1976592811@nixpkgs.nixlore.dev>
References: <386318@nixpkgs.nixlore.dev> <386318.rc1976592811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386318#discussion_r1976596736
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -37,6 +37,15 @@ in
>        '';
>      };
>  
> +    host = mkOption {
> +      type = types.nullOr types.nonEmptyStr;
> +      default = null;
> +      example = "127.0.0.1";

`'::'` throws a syntax error, as did `'[::]'` & I was never able to get either to work, but loopback `[::]` is the when not specified anyhow. This would make `127.0.0.1` a better example.
