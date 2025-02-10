From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add CAPTCHA support
Date: Mon, 10 Feb 2025 17:00:20 +0000
Message-ID: <380847.rc1949534450@nixpkgs.nixlore.dev>
In-Reply-To: <380847.patch.9c68d12ebaab@nixpkgs.nixlore.dev>
References: <380847@nixpkgs.nixlore.dev> <380847.patch.9c68d12ebaab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380847#discussion_r1949534450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -404,9 +456,38 @@ in
> [...]
> +      }
> +      {
> +        assertion = cfg.captcha.enable -> cfg.captcha.type != "image" -> cfg.captcha.siteKey != null;
> +        message = ''
> +          Using a CAPTCHA service that is not `image` requires providing a CAPTCHA site key through
> +          the `captcha.siteKey` option.
> +        '';
> +      }

```suggestion
      {
        assertion = cfg.captcha.enable -> cfg.captcha.type != "image" -> (cfg.captcha.secretFile != null && cfg.captcha.siteKey != null);
        message = ''
          Using a CAPTCHA service that is not `image` requires providing a CAPTCHA secret through
          the `captcha.secretFile` option and a CAPTCHA site key through the `captcha.siteKey` option.
        '';
      }
```
