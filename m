From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Fri, 06 Dec 2024 22:00:14 +0000
Message-ID: <350069.rc1874038985@nixpkgs.nixlore.dev>
In-Reply-To: <350069.patch.7a625d3ccf9b@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev> <350069.patch.7a625d3ccf9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1874038985
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -84,6 +114,19 @@ in
>          };
>        };
>  
> +      extraServerFlags = mkOption {
> +        type = types.listOf types.str;
> +        description = "Flags to add to the wivrn service.";
> +        default = [ ];
> +        example = literalExpression ''[ "--no-publish-service" ]'';

literalExpression is only required if you reference variables like `pkgs` or `config`.
```suggestion
        example = [ "--no-publish-service" ];
```
