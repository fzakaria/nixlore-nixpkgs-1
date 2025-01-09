From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Thu, 09 Jan 2025 08:00:36 +0000
Message-ID: <361759.rc1908311542@nixpkgs.nixlore.dev>
In-Reply-To: <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1908311542
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ]);
> +
> +  formatValue =
> +    v:
> +    if lib.isBool v then
> +      (if v then "1" else "0")
> +    else if lib.isList v then
> +      lib.concatStringsSep "," (map toString v)

`toString` shouldn't be necessary here because the type check will only allow strings to begin with.
