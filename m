From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Tue, 22 Oct 2024 13:33:59 +0000
Message-ID: <350302.rc1810741237@nixpkgs.nixlore.dev>
In-Reply-To: <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.patch.843aa8a01ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1810741237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +        default = false;
> +        description = ''
> +          If HTTP Strict Transport Security (HSTS) is enabled by
> +          `strictTransportSecurity.enable`, also specify the `includeSubdomains`
> +          directive, so that e.g. if the vhost is https://www.website.example it
> +          also sets the HSTS policy for https://sub.www.website.example. (Note
> +          that "sibling" domains like https://mail.website.example are not
> +          affected.)

```suggestion
          Also specify the `includeSubdomains` directive, so that e.g. if the virtual host is `https://www.example.com` it
          also sets the HSTS policy for `https://sub.www.example.com`
          
          ::: {.note}
          "Sibling" domains like https://mail.example.com are not affected.
          :::
```
