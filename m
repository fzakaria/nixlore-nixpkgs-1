From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmc-cli: init at 1.1.2
Date: Fri, 04 Jul 2025 09:52:40 +0000
Message-ID: <422351.rc2184903691@nixpkgs.nixlore.dev>
In-Reply-To: <422351.rc2184863079@nixpkgs.nixlore.dev>
References: <422351@nixpkgs.nixlore.dev> <422351.rc2184863079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422351#discussion_r2184903691
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    # Workaround to run all tests
> +    export HOME=$(mktemp -d)
> +
> +    runHook postConfigure
> +  '';

I tried implementing this but it didn't seem to work. `nix-build -A tmc-cli` started to return `error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "writableTmpDirAsHome"`
