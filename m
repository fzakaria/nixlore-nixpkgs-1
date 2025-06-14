From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale-infcloud: unstable-2022-04-18 -> 3.5.3
Date: Sat, 14 Jun 2025 14:23:56 +0000
Message-ID: <416675.rc2146959261@nixpkgs.nixlore.dev>
In-Reply-To: <416675.patch.91800eb1eee8@nixpkgs.nixlore.dev>
References: <416675@nixpkgs.nixlore.dev> <416675.patch.91800eb1eee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416675#discussion_r2146959261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
> @@ -17,6 +24,14 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-45YLZyjQabv92izrMS1euyPhn6AATY0p+p5/GXuQxnM=";
>    };
> 
> +  patchPhase = lib.optionalString withInfCloud ''
> +    runHook prePatch
> +    patch pyproject.toml < ${./pyproject_add_infcloud.patch}
> +    mkdir radicale/web/internal_data/infcloud
> +    cp -r ${infcloud}/* radicale/web/internal_data/infcloud

```suggestion
    cp -r ${infcloud} radicale/web/internal_data/infcloud
```
