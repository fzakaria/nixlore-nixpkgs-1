From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: check config, more tests & update desc
Date: Fri, 22 Nov 2024 15:27:48 +0000
Message-ID: <353950.rc1854113598@nixpkgs.nixlore.dev>
In-Reply-To: <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
References: <353950@nixpkgs.nixlore.dev> <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353950#discussion_r1854113598
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
> @@ -33,7 +93,7 @@ in {
>        };
>        basicAuthPasswordFile = lib.mkOption {
>          default = null;
> -        type = lib.types.nullOr lib.types.str;
> +        type = lib.types.either lib.types.str lib.types.path;

doesnt that mean that i can not manually set `basicAuthPasswordFile = null` if i want to explicitly set the default value again? I think the default should be included into the valid types 
(havent acutally tested as i am currently struggling with my system setup due to an regession)
