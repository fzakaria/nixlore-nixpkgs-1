From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: let users specify configuration file paths
Date: Sun, 24 Nov 2024 21:04:40 +0000
Message-ID: <358559.rc1855537901@nixpkgs.nixlore.dev>
In-Reply-To: <358559.rc1855533443@nixpkgs.nixlore.dev>
References: <358559@nixpkgs.nixlore.dev> <358559.rc1855533443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358559#discussion_r1855537901
X-GitHub-Login: commiterate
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

Forgot about restricted eval. :facepalm: 

This won't work then. Need to swap back to making the user an explicit module option and stop trying to load it from the configuration file.
