From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 06:57:16 +0000
Message-ID: <422311.rc2184567058@nixpkgs.nixlore.dev>
In-Reply-To: <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev> <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#discussion_r2184567058
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    coreutils
> +    gnused
> +  ];
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;

```suggestion
```
There's nothing to trigger these phases, they won't error. Also, shebangs won't be patched either (`/bin/bash` is outside of Nix management)
