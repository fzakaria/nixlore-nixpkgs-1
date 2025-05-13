From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Tue, 13 May 2025 15:00:30 +0000
Message-ID: <405753.rc2087049559@nixpkgs.nixlore.dev>
In-Reply-To: <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2087049559
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  dependencies = [
> +    packaging
> +    aiohttp
> +    requests
> +  ];
> +
> +  setupHook = ./setup-hook.sh;

Could you add a comment above that explains the reason for this `setupHook`? Something like
```suggestion
  # PySDL3 downloads SDL binaries itself by default so we set env variables to make it use the ones from nixpkgs
  # See https://pysdl3.readthedocs.io/en/latest/install.html#the-environment-variable-method 
  setupHook = ./setup-hook.sh;
```
