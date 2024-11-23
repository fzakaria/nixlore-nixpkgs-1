From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Sat, 23 Nov 2024 23:52:10 +0000
Message-ID: <350177.rc1855299549@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1831279580@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1831279580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1855299549
X-GitHub-Login: l0b0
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

> this might work tho the script expects an array of paths not a colon separated string

Is the current solution what you expected? Because it does work now. If not, please let me know what you'd want it to look like, as in that case I'm not certain what you mean.
