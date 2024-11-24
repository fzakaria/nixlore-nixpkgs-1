From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: let users specify configuration file paths
Date: Sun, 24 Nov 2024 20:57:09 +0000
Message-ID: <358559.rc1855533443@nixpkgs.nixlore.dev>
In-Reply-To: <358559.patch.43caf2e0f96e@nixpkgs.nixlore.dev>
References: <358559@nixpkgs.nixlore.dev> <358559.patch.43caf2e0f96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358559#discussion_r1855533443
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
> @@ -140,38 +193,39 @@ in
> [...]
> +      restartTriggers =
> +        [
> +          cfg.package
> +          cfg.mode
> +          configurationDirectory
> +        ]
> +        # If the file exists, use hashes instead of contents since contents may be long.
> +        ++ (map (file: if (builtins.pathExists file) then (builtins.hashFile "sha256" file) else file) [

I don't understand what you're doing here.

restartTriggers can only be files on the nix store. Which by definition are already a hash .

And there is no point in ever putting a non-existent nix store path in restart triggers.
