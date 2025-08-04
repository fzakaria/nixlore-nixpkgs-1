From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxengine: init at unstable-2025-04-14
Date: Mon, 04 Aug 2025 16:26:01 +0000
Message-ID: <425174.rc2251985857@nixpkgs.nixlore.dev>
In-Reply-To: <425174.patch.c3cf66ac6325@nixpkgs.nixlore.dev>
References: <425174@nixpkgs.nixlore.dev> <425174.patch.c3cf66ac6325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425174#discussion_r2251985857
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxengine/package.nix b/pkgs/by-name/fl/fluxengine/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    wxGTK32
> +    wrapGAppsHook3
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm555 {brother120tool,brother240tool,fluxengine,fluxengine-gui,upgrade-flux-file} $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 brother{120,240}tool fluxengine{,-gui} upgrade-flux-file -t $out/bin
    runHook postInstall
  '';
```
1. phases must remain adjustable
2. `mkdir -p` can be replaced by prepending the target dir with `-t`
