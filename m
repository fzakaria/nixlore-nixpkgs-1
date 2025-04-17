From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo-lts: 7.0.14 -> 11.0.0, forgejo: 10.0.3 -> 11.0.0
Date: Thu, 17 Apr 2025 13:40:23 +0000
Message-ID: <399322.rc2048980526@nixpkgs.nixlore.dev>
In-Reply-To: <399322.patch.bc1b7b43e06b@nixpkgs.nixlore.dev>
References: <399322@nixpkgs.nixlore.dev> <399322.patch.bc1b7b43e06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399322#discussion_r2048980526
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
> @@ -40,9 +40,9 @@ let
> [...]
>      inherit src version npmDepsHash;
>  
> -    patches = [
> -      ./package-json-npm-build-frontend.patch
> -    ];
> +    buildPhase = ''
> +      ./node_modules/.bin/webpack
> +    '';

Nice touch getting rid of the patch instead of rebasing it! I did not consider that!

---

Usually we would have to add `runHook` as well, but I'd argue this is fine as is, given you can't easily reach the `frontend` derivation to override it anyway.
  
```suggestion
    buildPhase = ''
      runHook preBuild
    
      ./node_modules/.bin/webpack
      
      runHook postBuild
    '';
```

Not blocking, just a fyi. Keep it as is if you want :)
