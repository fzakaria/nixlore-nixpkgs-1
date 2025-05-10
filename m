From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Sat, 10 May 2025 12:54:37 +0000
Message-ID: <405753.rc2083137517@nixpkgs.nixlore.dev>
In-Reply-To: <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2083137517
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/Aermoss/PySDL3/compare/v0.9.8b0..${src.rev}";
> +    description = "Pure Python wrapper for SDL3";
> +    homepage = "https://github.com/Aermoss/PySDL3";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jansol ];

Add `platforms`, otherwise hydra won't build it. From [the docs](https://pysdl3.readthedocs.io/en/latest/install.html#prerequisites) it should be 
```nix
platforms = [
    "aarch64-linux"
    "x86_64-linux"
    "aarch64-windows"
    "x86_64-windows"
    "aarch64-darwin"
    "x86_64-darwin"
]
```
