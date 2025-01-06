From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ejabberd: support rfc42 style options
Date: Mon, 06 Jan 2025 08:31:20 +0000
Message-ID: <312316.rc1903831013@nixpkgs.nixlore.dev>
In-Reply-To: <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
References: <312316@nixpkgs.nixlore.dev> <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312316#discussion_r1903831013
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -54,8 +58,20 @@ in {
> [...]
> +        '';
> +        default = configFile;
> +        defaultText = "generated from `settings.ejabberd.settings`";
> +      };
> +
> +      settings = lib.mkOption {
> +        description = ''
> +          Configuration for ejabberd. Refer to <https://docs.ejabberd.im/admin/configuration/> for details.

```suggestion
          Configuration for ejabberd. Refer to <https://docs.ejabberd.im/admin/configuration/> for details.
          
          Secrets can be passed with `systemd.services.ejabberd.serviceConfig.EnvironmentFile` using [ejabberd macros](https://www.process-one.net/blog/ejabberd-24-12/#macro)
```
Or we can add a `services.ejabberd.environmentFile` as other modules do
