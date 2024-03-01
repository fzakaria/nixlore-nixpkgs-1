From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undbx: init at 0.22-unstable-2019-02-11
Date: Fri, 01 Mar 2024 06:03:54 +0000
Message-ID: <291663.rc1508517866@nixpkgs.nixlore.dev>
In-Reply-To: <291663.rc1507518730@nixpkgs.nixlore.dev>
References: <291663@nixpkgs.nixlore.dev> <291663.rc1507518730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291663#discussion_r1508517866
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undbx/package.nix b/pkgs/by-name/un/undbx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-leregcv3dv/D3WvFkYyjQePdKi4BgE0aj5PY6JiSKl8=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  makeFlags = [
> +    "CC=cc"
> +  ];

the error is not platform related, it is the compiler used and the build using `-Werror` which makes warnings into errors. one fix is to remove `-Werror` flag. usually, i like to report the issue upstream as well.
