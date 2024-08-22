From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: automatic appservice registration option, pull login_shared_secret_map setting from env file
Date: Thu, 22 Aug 2024 12:12:44 +0000
Message-ID: <311681.rc1726939675@nixpkgs.nixlore.dev>
In-Reply-To: <311681.patch.a5bcea254268@nixpkgs.nixlore.dev>
References: <311681@nixpkgs.nixlore.dev> <311681.patch.a5bcea254268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311681#discussion_r1726939675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -108,6 +108,18 @@ in {
> [...]
>      };
> +
> +    registerToSynapse = lib.mkOption {
> +      type = lib.types.bool;
> +      default = config.services.matrix-synapse.enable;
> +      defaultText = lib.literalExpression ''
> +        config.services.matrix-synapse.enable
> +      '';

```suggestion
      defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
```
