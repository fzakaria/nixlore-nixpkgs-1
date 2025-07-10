From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:07:45 +0000
Message-ID: <402019.rc2197687681@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.a4796c3d1278@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.a4796c3d1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197687681
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-data/package.nix b/pkgs/by-name/de/depthai-data/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  # No build phase needed, this is just data
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/resources
> +    cp -r * $out/share/resources/

```suggestion
    cp -r ./. $out/share/resources/
```
This is more robust as it catches dotfiles too.

Also consider just symlinking to $src to avoid unnecessary copying (although it might make sense to do the copy here to reduce derivation count).
