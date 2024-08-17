From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-api-strict: remove with lib for meta
Date: Sat, 17 Aug 2024 22:07:10 +0000
Message-ID: <335446.rc1720840414@nixpkgs.nixlore.dev>
In-Reply-To: <335446.patch.8525a6907680@nixpkgs.nixlore.dev>
References: <335446@nixpkgs.nixlore.dev> <335446.patch.8525a6907680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335446#discussion_r1720840414
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-api-strict/default.nix b/pkgs/development/python-modules/array-api-strict/default.nix
> @@ -39,11 +39,11 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      homepage = "https://data-apis.org/array-api-strict";
>      changelog = "https://github.com/data-apis/array-api-strict/releases/tag/${version}";
>      description = "A strict, minimal implementation of the Python array API";
> -    license = licenses.bsd3;
> -    maintainers = [ maintainers.berquist ];
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.berquist ];

```suggestion
    maintainers = with lib.maintainers; [ berquist ];
```

Optional style change, not a blocker. See the discussion in #331085 and choose whether you want to keep this as-is, or use `with`.
