From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/elasticsearch: refactoring
Date: Fri, 05 Jul 2024 01:23:15 +0000
Message-ID: <324692.rc1666141581@nixpkgs.nixlore.dev>
In-Reply-To: <324692.patch.2ce012f2b963@nixpkgs.nixlore.dev>
References: <324692@nixpkgs.nixlore.dev> <324692.patch.2ce012f2b963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324692#discussion_r1666141581
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -82,10 +90,10 @@ in
>        type = types.bool;
>      };
>  
> -    extraConf = mkOption {
> +    extraConfig = mkOption {

it would be better to replace this option entirely with a new `settings` option which is of type `(pkgs.formats.yml {}).type`
