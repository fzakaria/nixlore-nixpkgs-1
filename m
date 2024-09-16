From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Mon, 16 Sep 2024 18:28:04 +0000
Message-ID: <288443.rc1761653360@nixpkgs.nixlore.dev>
In-Reply-To: <288443.patch.0cbfabfa486e@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.patch.0cbfabfa486e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1761653360
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/broadcast-box/package.nix b/pkgs/by-name/br/broadcast-box/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --replace-fail './web/build' '${placeholder "out"}/share'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share
> +    cp -r ${frontend}/build/* $out/share

I would prefer this to be like this:
```suggestion
    cp -r $frontend/build/* $out/share
```

Note that `${}` is evaluated by Nix so the final value of `installPhase` would contain a static reference to the store path of the `frontend` derivation. If you wish to use `${}` as part of shell syntax, you need to escape the $ with two single quotes like this:

```suggestion
    cp -r ''${frontend}/build/* $out/share
```

This allows users to override the frontend package if they ever wish to do so, like this:

```nix
pkgs.broadcast-box.overrideAttrs (prevAttrs: {
  frontend = prevAttrs.frontend.override {...};
});
```
