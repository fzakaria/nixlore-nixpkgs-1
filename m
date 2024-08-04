From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 12:33:29 +0000
Message-ID: <331491.rc1703175259@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1703138916@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1703138916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1703175259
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

I added it but changed it so it queries outputsToInstall instead, i think this is wat it needs to follow, correct me if im wrong
