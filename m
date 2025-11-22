From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sat, 22 Nov 2025 16:47:25 +0000
Message-ID: <415184.rc2553236529@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2553236529
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    mkdir -p $out/share
> +    cp -r freedesktop/share/{applications,icons} $out/share
> +  '';
> +
> +  sphinxRoot = "doc_src";
> +
> +  postInstallSphinx = ''
> +    ln -s ''${!outputDoc}/share/doc/$name/html $out/${python.sitePackages}/snappy/doc

```suggestion
    ln -s ${placeholder "doc"}/share/doc/$name/html $out/${python.sitePackages}/snappy/doc
