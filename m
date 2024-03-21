From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thanos: Added grpc-compression option
Date: Thu, 21 Mar 2024 19:25:06 +0000
Message-ID: <296759.rc1534538803@nixpkgs.nixlore.dev>
In-Reply-To: <296759.patch.50fcbfbe26ef@nixpkgs.nixlore.dev>
References: <296759@nixpkgs.nixlore.dev> <296759.patch.50fcbfbe26ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296759#discussion_r1534538803
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
> @@ -187,6 +187,10 @@ let
>          Make sure this address is routable from other components.
>        '';
>  
> +      grpc-compression = mkParam types.str ''
> +        Compression algorithm to use for gRPC requests to other clients.
> +      '';
> +

Hello, sorry for the late review.

https://github.com/search?q=repo%3Athanos-io%2Fthanos%20grpc-compression&type=code

* `grpc-compression` option is only available with `query` subcommand
* `receive` subcommand uses `receive.grpc-compression` option

I think you should move the `grpc-compression` parameter in the `query` parameters (~line 337).

What do you think?
