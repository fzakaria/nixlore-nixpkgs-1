From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invoiceplane: add nginx as a webserver option
Date: Wed, 15 Nov 2023 14:48:21 +0000
Message-ID: <267519.rc1394311925@nixpkgs.nixlore.dev>
In-Reply-To: <267519.patch.a7f4774e55b6@nixpkgs.nixlore.dev>
References: <267519@nixpkgs.nixlore.dev> <267519.patch.a7f4774e55b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267519#discussion_r1394311925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -354,5 +353,39 @@ in
> [...]
>    })
>  
> +  (mkIf (cfg.webserver == "nginx") {
> +    services.nginx = {
> +      enable = true;
> +      virtualHosts = mapAttrs' (hostName: cfg: (
> +        nameValuePair "${hostName}" {
> +          root = "${pkg hostName cfg}";

```suggestion
          root = pkg hostName cfg;
```
