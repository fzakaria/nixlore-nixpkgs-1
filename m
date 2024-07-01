From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 01 Jul 2024 04:00:07 +0000
Message-ID: <316975.rc1660423266@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1660423266
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,170 @@
> [...]
> +  applicationExists = builtins.hasAttr "application" cfg.config.json;
> +  applicationListNotEmpty = (
> +    if builtins.isList cfg.config.json.application
> +    then if builtins.length cfg.config.json.application == 0
> +      then false
> +      else true
> +    else true
> +  );

How about

```suggestion
  applicationListNotEmpty = (
    if builtins.isList cfg.config.json.application
    then builtins.length cfg.config.json.application != 0
    else true
  );
```
