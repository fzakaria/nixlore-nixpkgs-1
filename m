From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Wed, 06 Mar 2024 18:00:07 +0000
Message-ID: <293817.rc1514932640@nixpkgs.nixlore.dev>
In-Reply-To: <293817.patch.86feff1d442f@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.patch.86feff1d442f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1514932640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      yarn --offline run build
> +      popd
> +      runHook postBuild
> +    '';
> +    nativeBuildInputs = [makeWrapper yarn prefetch-yarn-deps];
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r node_modules $out/node_modules

```suggestion
      cp -r node_modules $out/share/your-spotify/node_modules
```

We should keep $out a bit clean
