From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tre: 0.8.0 -> 0.9.0
Date: Tue, 21 Jan 2025 14:38:34 +0000
Message-ID: <365785.rc1923848521@nixpkgs.nixlore.dev>
In-Reply-To: <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
References: <365785@nixpkgs.nixlore.dev> <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365785#discussion_r1923848521
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tre/package.nix b/pkgs/by-name/tr/tre/package.nix
> @@ -1,30 +1,57 @@
> [...]
> +      libiconv
> +    ];
> +
> +  autoreconfPhase = ''
> +    runHook preAutoreconf
> +    ./utils/autogen.sh
> +    runHook postAutoreconf
> +  '';

```suggestion
  preConfigure = ''
    ./utils/autogen.sh
  '';
```
autoreconfHook would have done `appendToVar preConfigurePhases autoreconfPhase`. Simplify to just use preConfigure directly.
