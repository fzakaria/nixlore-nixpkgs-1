From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 13:02:28 +0000
Message-ID: <331491.rc1703188153@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1703138916@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1703138916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1703188153
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +        ''
> +    + lib.optionalString stdenvNoCC.isDarwin ''
> +      mkdir -p $out/Applications
> +      find ./ -type d -name "*.app" -exec cp -r {} /destination/directory $out/Applications \;
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';

Because if the user wants to only install the out and not doc and examples they will override the meta.outputsToInstall because if you remove outputs it doesnt build anymore
