From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Sun, 07 Jan 2024 18:41:35 +0000
Message-ID: <278225.rc1444053170@nixpkgs.nixlore.dev>
In-Reply-To: <278225.patch.c7b66c7165a6@nixpkgs.nixlore.dev>
References: <278225@nixpkgs.nixlore.dev> <278225.patch.c7b66c7165a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278225#discussion_r1444053170
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-math/package.nix b/pkgs/by-name/fi/fira-math/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      glyphslib
> +      toml
> +    ]))
> +  ];
> +
> +  buildPhase = ''
> +    python scripts/build.py
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild

    python scripts/build.py

    runHook postBuild
  '';
```
