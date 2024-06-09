From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Sun, 09 Jun 2024 13:56:38 +0000
Message-ID: <299093.rc1632301670@nixpkgs.nixlore.dev>
In-Reply-To: <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1632301670
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    tzdata
> +    glib
> +    libical
> +  ];

These dependencies are not split correctly. (`strictDeps = true` could enforce proper separation here)

- pkg-config is invoked at built time, so it needs to go to `nativeBuildInputs`
- glib gets compiled & linked against, so it needs to go to `buildInputs`

tzdata & libical don't seem to make any difference on the build result. I see that libical at least is present in upstream's hardcoded FHS include flags, so maybe it's included in case it's ever needed? Not sure about tzdata, please decide on your own if it's really needed & which input it needs to go into - I'll leave it as-is for the suggestion.

The Makefile also uses a hardcoded `pkg-config`, which we don't always have.
```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace-fail 'pkg-config' "$PKG_CONFIG"
  '';

  nativeBuildInputs = [
    pkg-config
    tzdata
  ];

  buildInputs = [
    glib
    libical
  ];
```
