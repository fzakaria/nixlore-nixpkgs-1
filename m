From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 16:10:25 +0000
Message-ID: <342365.rc1807881810@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1807771933@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1807771933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807881810
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +      openal
> +      SDL2
> +      sqlite
> +    ];
> +
> +    # nixpkgs' gcc stack currently appears to not support LTO
> +    postPatch = ''
> +      sed -i '/LinkTimeOptimization/d' ./premake5.lua

> Where

Exactly here. I.e.

```suggestion
      substituteInPlace premake5.lua \
        --replace-fail 'flags "LinkTimeOptimization"' 'removeflags "LinkTimeOptimization"'
```

> I didn't write this so I'm not familiar with that.

Please do familiarise yourself with this if you want to submit & maintain the package. If anything here ever breaks, then *someone* will need to fix it.
