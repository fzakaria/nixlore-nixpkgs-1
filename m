From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: init at 0.7.0
Date: Thu, 26 Oct 2023 11:01:58 +0000
Message-ID: <263457.rc1372977671@nixpkgs.nixlore.dev>
In-Reply-To: <263457.rc1372517995@nixpkgs.nixlore.dev>
References: <263457@nixpkgs.nixlore.dev> <263457.rc1372517995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263457#discussion_r1372977671
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    just
> +    scdoc
> +  ];
> +
> +  # There are no tests
> +  doCheck = false;

I think that Rust packages are an exception to such rule. The [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#rust) on the `Disabling package-tests` section of `Rust` states:

>  In some instances, it may be necessary to disable testing altogether (with doCheck = false;):
> 
> - If no tests exist – the checkPhase should be explicitly disabled to skip unnecessary build steps to speed up the build.
