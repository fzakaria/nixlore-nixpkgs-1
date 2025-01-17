From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{rippled,rippleDataApi}: drop
Date: Fri, 17 Jan 2025 18:19:06 +0000
Message-ID: <374568.rc1920581125@nixpkgs.nixlore.dev>
In-Reply-To: <374568.patch.f0726244095f@nixpkgs.nixlore.dev>
References: <374568@nixpkgs.nixlore.dev> <374568.patch.f0726244095f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374568#discussion_r1920581125
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -295,6 +295,12 @@ in
> [...]
>        The corresponding package was broken and removed from nixpkgs.
>      '')
> +    (mkRemovedOptionModule ["services" "rippled"] ''
> +      The corresponding package was broken, abandoned upstream and thus removed from nixpkgs.
> +    '')
> +    (mkRemovedOptionModule ["services" "rippleDataApi"] ''
> +      The corresponding package was broken, abandoned upstream and thus removed from nixpkgs.
> +    '')

```suggestion
    (mkRemovedOptionModule [ "services" "rippled" ] ''
      The corresponding package was broken, abandoned upstream and thus removed from nixpkgs.
    '')
    (mkRemovedOptionModule [ "services" "rippleDataApi" ] ''
      The corresponding package was broken, abandoned upstream and thus removed from nixpkgs.
    '')
```

Otherwise nixfmt-rfc-style checker is unhappy
