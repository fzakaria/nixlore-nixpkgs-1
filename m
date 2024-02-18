From: "dudeofawesome" <dudeofawesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Sun, 18 Feb 2024 08:05:41 +0000
Message-ID: <287582.rc1493648452@nixpkgs.nixlore.dev>
In-Reply-To: <287582.rc1488859472@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.rc1488859472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1493648452
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,141 @@
> [...]
> +            })
> +          else null;
> +        createUser = cfg.user == "scrutiny-collector";
> +      in
> +      {
> +        environment.systemPackages = [ cfg.package ];
> +
> +        users.groups.${cfg.group} = lib.mkIf createUser { };

Here's an example of creating a group with an empty attrset, and then adding a user to that group: https://superuser.com/a/1352988
