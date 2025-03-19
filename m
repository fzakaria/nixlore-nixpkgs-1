From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_{8,9,10}: add updateScript; pnpm_10: 10.6.3 -> 10.6.5
Date: Wed, 19 Mar 2025 12:32:23 +0000
Message-ID: <390687.rc2003218772@nixpkgs.nixlore.dev>
In-Reply-To: <390687.rc1999038058@nixpkgs.nixlore.dev>
References: <390687@nixpkgs.nixlore.dev> <390687.rc1999038058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390687#discussion_r2003218772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -75,6 +79,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        tests.version = lib.optionalAttrs withNode (
>          testers.testVersion { package = finalAttrs.finalPackage; }
>        );
> +      updateScript = writeScript "discord-update-script" ''
> +        #!/usr/bin/env nix-shell
> +        #!nix-shell -i bash -p curl jq common-updater-scripts

I don't think setting --pure here is a good idea. It will break the script when a proxy is being used and specifying all possible envs is not possible.
