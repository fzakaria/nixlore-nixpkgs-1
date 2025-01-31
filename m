From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lua: init at 0-unstable-2025-01-27
Date: Fri, 31 Jan 2025 18:21:09 +0000
Message-ID: <378241.rc1937742080@nixpkgs.nixlore.dev>
In-Reply-To: <378241.r2587500072@nixpkgs.nixlore.dev>
References: <378241@nixpkgs.nixlore.dev> <378241.r2587500072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378241#discussion_r1937742080
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lua/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lua/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "syohex";
> +    repo = "emacs-lua";
> +    rev = "501189b5fc069fcead8843b2b0ad510c08de1397";
> +    hash = "sha256-psCrto12p03R9XxPtDYTMB5vcRVWj+Blq7D30nLsSbU=";
> +  };
> +
> +  preBuild = ''
> +    make LUA_VERSION=${lua.luaversion}

```suggestion
    make LUA_VERSION=${lua.luaversion} CC=$CC LD=$CC
```

This is necessary if you want to support darwin.
