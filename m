From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tre: 0.8.0 -> 0.9.0
Date: Sat, 18 Jan 2025 14:20:04 +0000
Message-ID: <365785.rc1921077064@nixpkgs.nixlore.dev>
In-Reply-To: <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
References: <365785@nixpkgs.nixlore.dev> <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365785#discussion_r1921077064
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tre/package.nix b/pkgs/by-name/tr/tre/package.nix
> @@ -1,30 +1,56 @@
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      libiconv
> +    ];
> +
> +  autoreconfPhase = ''
> +    ./utils/autogen.sh
> +  '';

```suggestion
  autoreconfPhase = ''
    runHook preAutoreconf
    ./utils/autogen.sh
    runHook postAutoreconf
  '';
```
