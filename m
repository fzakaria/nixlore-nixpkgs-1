From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sun, 15 Mar 2026 05:28:57 +0000
Message-ID: <363992.rc2936280244@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2936280244
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +      hash = "sha256-a0Uxwjd8//IKZQhIxnF/pYBtq/FX9CBs5wU4k9tAS2g=";
> +      fetchSubmodules = true;
> +    };
> +
> +    postUnpack = ''
> +      tar xf ${firefoxSrc}
> +      mkdir -p source/engine
> +      mv firefox-${firefoxVersion} source/engine

Nitpick: this can be shortened.

```suggestion
      mkdir source/engine
      tar --extract --file=${firefoxSrc} --directory=source/engine
```
