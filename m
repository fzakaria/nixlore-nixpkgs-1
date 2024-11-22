From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 11:39:04 +0000
Message-ID: <357830.rc1853779642@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1853779642
X-GitHub-Login: xanderio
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

We don't need to link the config into `/etc` we can just pass the store path directly.

By placing this in the let in at the top, where `settingsFormat` is defined.

```nix
configFile = settingsFormat.generate "omnom-config.yml" cfg.settings; 
``` 

And then replacing this line with `--config ${configFile}`
