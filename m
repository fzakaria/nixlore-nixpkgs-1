From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pter: init at 3.20.1
Date: Tue, 24 Jun 2025 12:32:55 +0000
Message-ID: <419544.rc2163868002@nixpkgs.nixlore.dev>
In-Reply-To: <419544.patch.74fe3754ad74@nixpkgs.nixlore.dev>
References: <419544@nixpkgs.nixlore.dev> <419544.patch.74fe3754ad74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419544#discussion_r2163868002
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cursedspace/default.nix b/pkgs/development/python-modules/cursedspace/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  postPatch = ''
> +    # Remove the problematic man page from data_files
> +    substituteInPlace setup.py \
> +      --replace-fail "('share/man/man3', ['man/cursedspace.3'])," ""
> +  '';

you can add `docutils` as a build-system dependency to not have to remove this logic.
