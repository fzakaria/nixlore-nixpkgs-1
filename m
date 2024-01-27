From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 27 Jan 2024 22:35:24 +0000
Message-ID: <274052.rc1468672347@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1847301366@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1847301366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1468672347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,267 @@
> [...]
> +
> +      # draupnir will try to load a config from "./config/default.yaml" in the working directory
> +      # -> let's place the generated config there
> +      mkdir -p ${cfg.dataPath}/config
> +
> +      # merge all config files into one, overriding settings of the previous one with the next config
> +      # e.g. "eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' filea.yaml fileb.yaml" will merge filea.yaml with fileb.yaml
> +      ${pkgs.yq-go}/bin/yq eval-all -P '${yqEvalStr}' ${yqEvalArgs} > ${cfg.dataPath}/config/default.yaml

We decided against config merging.

```suggestion

```
