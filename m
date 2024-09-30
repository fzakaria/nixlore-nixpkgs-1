From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] :house_with_garden: Home Assistant Refresh
Date: Mon, 30 Sep 2024 18:06:17 +0000
Message-ID: <340251.rc1781554803@nixpkgs.nixlore.dev>
In-Reply-To: <340251.patch.517621844077@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev> <340251.patch.517621844077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251#discussion_r1781554803
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -11,7 +44,7 @@ let
>    # options shown in settings.
>    # We post-process the result to add support for YAML functions, like secrets or includes, see e.g.
>    # https://www.home-assistant.io/docs/configuration/secrets/
> -  filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [ null ])) (lib.recursiveUpdate customLovelaceModulesResources (cfg.config or {}));
> +  filteredConfig = converge (filterAttrsRecursive (_: v: ! elem v [ null ])) (recursiveUpdate lovelaceResourceConfig (cfg.config or {}));

```suggestion
  filteredConfig = converge (filterAttrsRecursive (_: v: v != null)) (recursiveUpdate lovelaceResourceConfig (cfg.config or {}));
```
