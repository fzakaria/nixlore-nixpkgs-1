From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: check config, more tests & update desc
Date: Fri, 22 Nov 2024 16:16:15 +0000
Message-ID: <353950.rc1854208942@nixpkgs.nixlore.dev>
In-Reply-To: <353950.rc1854113598@nixpkgs.nixlore.dev>
References: <353950@nixpkgs.nixlore.dev> <353950.rc1854113598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353950#discussion_r1854208942
X-GitHub-Login: Ma27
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

I still think that types.path for secrets is a huge footgun. As soon as somebody does `${foo}` rather than `toString foo` in a subsequent change somewhere, the file will be written into the store __without a warning__.
