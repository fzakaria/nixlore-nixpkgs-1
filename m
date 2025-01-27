From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:21:30 +0000
Message-ID: <376299.rc1929996372@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929996372
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +            bun
> +          ] ++ args'.nativeBuildInputs;
> +
> +          installPhase = ''
> +            runHook preInstall
> +
> +            export HOME=$(mktemp -d)
> +            export BUN_INSTALL_CACHE_DIR=$out

```suggestion
            export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
```
