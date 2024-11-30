From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Sat, 30 Nov 2024 01:23:06 +0000
Message-ID: <355894.rc1864032786@nixpkgs.nixlore.dev>
In-Reply-To: <355894.patch.3111f846e9d1@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.patch.3111f846e9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1864032786
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    rustc
> +    rustPlatform.cargoSetupHook
> +  ];
> +
> +  buildInputs = [
> +    typos
> +  ];
> +

```suggestion
```
This seems to only be called by `git-cliff`, which shouldn't be happening when we're only building. If it is required though, it should be in `nativeBuildInputs` so that we can ensure the system building this can actually execute it
