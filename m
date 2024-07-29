From: "flohessling" <flohessling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: fix executable name
Date: Mon, 29 Jul 2024 12:22:06 +0000
Message-ID: <329929.rc1695118408@nixpkgs.nixlore.dev>
In-Reply-To: <329929.rc1694970297@nixpkgs.nixlore.dev>
References: <329929@nixpkgs.nixlore.dev> <329929.rc1694970297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329929#discussion_r1695118408
X-GitHub-Login: flohessling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix b/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix
> @@ -60,6 +60,15 @@ buildGoModule rec {
> [...]
> +  # Currently there seems to be no way to add the ouput parameter to 'go build' to set
> +  # the binary name.
> +  installPhase = ''
> +    runHook preInstall
> +    ln -s sessionmanagerplugin-main $out/bin/session-manager-plugin
> +    runHook postInstall
> +  '';
> +

I've removed the `installPhase` and added the `postBuild` according to your suggestion.

I've also squashed the two commits into a single one.

Thank you!
