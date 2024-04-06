From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Sat, 06 Apr 2024 11:23:01 +0000
Message-ID: <294716.rc1554569260@nixpkgs.nixlore.dev>
In-Reply-To: <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1554569260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +   wrapGAppsHook
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  prePatch = ''
> +    substitute ./src/ibmsl.c ./src/ibmsl.c --subst-var out
> +    '';

```suggestion
  postPatch = ''
    substitute ./src/ibmsl.c ./src/ibmsl.c --subst-var out
  '';
```
