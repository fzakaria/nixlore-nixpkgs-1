From: "fkusei" <fkusei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automatix: init at 1.12.1
Date: Wed, 08 Nov 2023 12:48:51 +0000
Message-ID: <266261.rc1386569935@nixpkgs.nixlore.dev>
In-Reply-To: <266261.patch.c83e4a338650@nixpkgs.nixlore.dev>
References: <266261@nixpkgs.nixlore.dev> <266261.patch.c83e4a338650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266261#discussion_r1386569935
X-GitHub-Login: fkusei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automatix/default.nix b/pkgs/development/python-modules/automatix/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Lgft8lUUu8kKpoSutw7VxRz6Ktws2HG+0H7KfSoSFrA=";
> +  };
> +
> +  # The dependency on bundlewrap and bundlewrap-teamvault is undeclared
> +  propagatedBuildInputs = [ pyyaml importlib-metadata bundlewrap bundlewrap-teamvault ];

If this is true, please report this issue upstream. As far as i understand the automatix documentation, the dependencies on `bundlewrap` and `bundlewrap-teamvault` should be loose, aka you only need those if you intend to use bundlewrap or teamvault in your automatix scripts.
