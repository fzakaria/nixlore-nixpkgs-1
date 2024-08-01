From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 20:40:48 +0000
Message-ID: <331491.rc1700816385@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700816385
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    + lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/Applications
> +      cp -R *.app $out/Applications
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';
> +

```suggestion

passthru.updateScript = nix-update-script { };
```

To semi-automate update of this package. (I haven't tested if it works tho)
