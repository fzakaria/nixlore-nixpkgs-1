From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Thu, 10 Oct 2024 09:17:01 +0000
Message-ID: <347579.rc1795038640@nixpkgs.nixlore.dev>
In-Reply-To: <347579.rc1794198723@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.rc1794198723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1795038640
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-cert.nix b/nixos/modules/services/networking/tailscale-cert.nix
> @@ -0,0 +1,143 @@
> [...]
> +        Directory name under /var/lib/ where to store certificates and keys.
> +      '';
> +    };
> +
> +    certFile = lib.mkOption {
> +      type = lib.types.str;
> +      default = "${cfg.domain}.crt";
> +      defaultText = lib.literalExpression "config.${opt.domain}.crt";

I hadn't noticed that the value of `defaultText` wasn't correct. Now it looks like this, which I think is correct:
```
services.tailscale-cert.certFile
           File name for cert under <option>services.tailscale-cert.dataDir</option>

           Type: string

           Default: "${config.services.tailscale-cert.domain}.crt"
```
Does this make sense?
