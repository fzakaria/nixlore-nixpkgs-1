From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Wed, 06 Nov 2024 19:31:52 +0000
Message-ID: <350177.rc1831602033@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1831279580@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1831279580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1831602033
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +        cp "${docFile}" "$out/share/doc/${docFile.name}"
> +      '') docFiles
> +    ))
> +    + ''
> +      runHook postInstall
> +    '';
> +
> +  appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") (finalAttrs.buildInputs);

this might work tho the script expects an array of paths not a colon separated string
