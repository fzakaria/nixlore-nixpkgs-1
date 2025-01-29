From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parallel-ssh: init at 2.13.0 with dependencies
Date: Wed, 29 Jan 2025 23:54:30 +0000
Message-ID: <375143.rc1934821841@nixpkgs.nixlore.dev>
In-Reply-To: <375143.rc1933472638@nixpkgs.nixlore.dev>
References: <375143@nixpkgs.nixlore.dev> <375143.rc1933472638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375143#discussion_r1934821841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssh-python/default.nix b/pkgs/development/python-modules/ssh-python/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    cython
> +    openssl
> +    zlib
> +    libssh

`cython` should go in `dependencies`.
You are right, they are more or less equivalent but `dependencies` should be limited to python runtime dependencies.
