From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Thu, 20 Jun 2024 17:49:24 +0000
Message-ID: <320836.rc1647939220@nixpkgs.nixlore.dev>
In-Reply-To: <320836.patch.3ac49bcf9448@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev> <320836.patch.3ac49bcf9448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#discussion_r1647939220
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/bluemap.nix b/nixos/modules/services/web-servers/bluemap.nix
> @@ -267,6 +265,12 @@ in {
> [...]
>            '';
>          }
> +        { assertion = cfg.enableNginx -> cfg.host != null;
> +          message = ''
> +            Nginx is enabled to serve the bluemap webapp, but you have not assigned a host
> +            to use. You can do this by setting `services.bluemap.host = "hostname"`.
> +          '';
> +        }

I think unfortunately since the option now doesn't have a default it won't be null.

Instead it will  just not be present in the configuration. That means you can't have an assertion on this being null. You have to just trust the module system to complain that it is undefined (with a slightly worse error message), rather than having this manual assertion

```suggestion
```
