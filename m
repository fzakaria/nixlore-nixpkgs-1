From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 02:32:57 +0000
Message-ID: <269356.rc1406999266@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.eda44b741587@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.eda44b741587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406999266
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
> @@ -0,0 +1,126 @@
> [...]
> +  };
> +
> +  justAttrNames = path: value:
> +    let
> +      attempt =
> +        if lib.isDerivation value &&
> +           # in some places we have *derivations* with jobsets as subattributes, ugh
> +           (value.recurseForRelease or false) != true then

```suggestion
           ! (value.__attrsFailEvaluation or false) then
```

I suggest this be renamed. Also use `!` to be less confusing
