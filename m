From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/elasticsearch: refactoring
Date: Fri, 05 Jul 2024 01:21:01 +0000
Message-ID: <324692.rc1666140701@nixpkgs.nixlore.dev>
In-Reply-To: <324692.patch.2ce012f2b963@nixpkgs.nixlore.dev>
References: <324692@nixpkgs.nixlore.dev> <324692.patch.2ce012f2b963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324692#discussion_r1666140701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -167,7 +187,8 @@ in
>        };
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/elasticsearch ${toString cfg.extraCmdLineOptions}";
> -        User = "elasticsearch";
> +        User = cfg.user;
> +        Group = cfg.group;
>          PermissionsStartOnly = true;

`PermissionsStartOnly` was deprecated years ago... any chance you want to improve this part of the module too?
