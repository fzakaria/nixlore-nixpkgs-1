From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Thu, 07 Nov 2024 06:54:52 +0000
Message-ID: <354029.rc1832147419@nixpkgs.nixlore.dev>
In-Reply-To: <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1832147419
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -0,0 +1,78 @@
> [...]
> +    **kwargs: bool | str,
> +) -> Path:
> +    if pre_attr or file:
> +        run_args = [
> +            "nix-build",
> +            file or "default.nix",
> +            "--attr",
> +            f"{'.'.join([x for x in [pre_attr, attr] if x])}",

```suggestion
            f"{'.'.join(x for x in [pre_attr, attr] if x)}",
```
