From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Mon, 01 Jul 2024 22:54:36 +0000
Message-ID: <323154.rc1661614120@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1659493832@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1659493832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1661614120
X-GitHub-Login: samuela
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

> The "if broken then jaxlib-bin else jaxlib-build" logic existed in the jax package.

Yes, I wrote this in order to fix the build on darwin.

> Ok, there was already an alias in place

Actually, there is/was currently no such alias in place. The "if broken then jaxlib-bin else jaxlib-build" was only logic local to the jax package so that it would use jaxlib in `checkPhase`, but its impact was limited to that. See https://github.com/NixOS/nixpkgs/blob/6a8b9742401bba8771e5f8afe7b240b4410869cd/pkgs/development/python-modules/jax/default.nix#L29
