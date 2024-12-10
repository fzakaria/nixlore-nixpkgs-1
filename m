From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syspower: init at 0-unstable-2024-12-12
Date: Tue, 10 Dec 2024 02:31:16 +0000
Message-ID: <363716.rc1877123281@nixpkgs.nixlore.dev>
In-Reply-To: <363716.rc1876911690@nixpkgs.nixlore.dev>
References: <363716@nixpkgs.nixlore.dev> <363716.rc1876911690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363716#discussion_r1877123281
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    gtk4-layer-shell
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ];
> +

It's [`builtins.placeholder`](https://nix.dev/manual/nix/2.25/language/builtins#builtins-placeholder). It's basically `$out`, but usable anywhere -- which is good for this case since `env` attributes usually get escaped when trying to use env vars like `$out`
