From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Thu, 15 Feb 2024 00:17:28 +0000
Message-ID: <286368.rc1490218652@nixpkgs.nixlore.dev>
In-Reply-To: <286368.patch.a9ae08ce3d8c@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.patch.a9ae08ce3d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1490218652
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  preConfigure = ''
> +    substituteInPlace setup.py \
> +      --replace "version = get_version()," \
> +                "version = '${version}'," \
> +
> +    substituteInPlace setup.py \
> +      --replace "long_description=format_readme_for_pypi()," \
> +                "long_description='\n'.join(Path('README.rst').read_text().splitlines()),"

Please add a comment describing why `format_readme_for_pypi` is avoided
