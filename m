From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kitty reproducibility fix
Date: Wed, 26 Mar 2025 15:24:19 +0000
Message-ID: <393392.rc2014426827@nixpkgs.nixlore.dev>
In-Reply-To: <393392.patch.99f5c0a5853b@nixpkgs.nixlore.dev>
References: <393392@nixpkgs.nixlore.dev> <393392.patch.99f5c0a5853b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393392#discussion_r2014426827
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
> @@ -186,8 +186,15 @@ buildPythonApplication rec {
>          --disable-link-time-optimization \
>          ${commonOptions}
>        '';
> +      reproducibilityOptions = ''
> +        export PYTHONHASHSEED=0
> +        export LC_ALL=C.UTF-8
> +        export TZ=UTC

```suggestion
```
None of these do anything in the Nix sandbox.
