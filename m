From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.benqprojector: init at 0.1.3
Date: Sun, 20 Apr 2025 03:28:45 +0000
Message-ID: <400094.rc2051625672@nixpkgs.nixlore.dev>
In-Reply-To: <400094.patch.44dd157b6fdd@nixpkgs.nixlore.dev>
References: <400094@nixpkgs.nixlore.dev> <400094.patch.44dd157b6fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400094#discussion_r2051625672
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -111,7 +111,9 @@ let
>      hasAttrByPath (splitString "." component) cfg.config
>      || useComponentPlatform component
>      || useExplicitComponent component
> -    || builtins.elem component (cfg.extraComponents ++ cfg.defaultIntegrations);
> +    || builtins.elem component (
> +      cfg.extraComponents ++ cfg.defaultIntegrations ++ map (x: x.domain) cfg.customComponents

Looks good to me, especially since https://developers.home-assistant.io/docs/creating_integration_manifest/#domain says

> This domain has to be unique and cannot be changed.

But
```suggestion
      cfg.extraComponents ++ cfg.defaultIntegrations ++ map (getAttr "domain") cfg.customComponents
```
is maybe nicer.
