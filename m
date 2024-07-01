From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Mon, 01 Jul 2024 16:33:59 +0000
Message-ID: <323154.rc1661298529@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1659493832@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1659493832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1661298529
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6114,13 +6114,13 @@ self: super: with self; {
>      IOKit = pkgs.darwin.apple_sdk_11_0.IOKit;
>    };
>  
> -  jaxlib = self.jaxlib-build;
> +  jaxlib = if self.jaxlib-build.meta.broken then self.jaxlib-bin else self.jaxlib-build;

> Yes but whether shipping a substitute "product" counts as "it's still working" is a matter of setting expectations.

Agreed. One difference I glossed over is that the `jaxlib-source` also supports different `mtl` variants. If the user overrides that package, he could be surprised by the switch.
