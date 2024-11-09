From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 23:15:32 +0000
Message-ID: <349149.rc1835543689@nixpkgs.nixlore.dev>
In-Reply-To: <349149.rc1835520937@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.rc1835520937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835543689
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  postYarnConfigHook = lib.optional (settings != { }) ''
> +    echo "Writing settings override..."
> +    yq --output-format yml '${builtins.toFile "conf.json" ''${builtins.toJSON settings}''}' > user-data/conf.yml
> +    yarn validate-config --offline
> +  '';
> +  installPhase = ''
> +    mkdir $out
> +    cp -R dist/* $out

> Not too familiar with yarn, but would `yarnInstallHook` handle this for you? 

Granted it's been a while since I initially packaged this but for posterity: If I leave this step out it ends up as an empty derivation. I believe it may be related to `dodist`, which I disabled since it compresses things into an archive of some form which isn't useful in this particular case.
