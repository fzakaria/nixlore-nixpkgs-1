From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 17:21:48 +0000
Message-ID: <357830.rc1854339921@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1853779642@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1853779642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1854339921
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,182 @@
> [...]
> +
> +      serviceConfig = {
> +        DynamicUser = isDynamicUser;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = ''
> +          ${lib.getExe cfg.package} listen \
> +            --config /etc/omnom/config.yml \

In my opinion having the config in `/etc` makes it easier for the users to find and read, without having to hunt down the generated config.
