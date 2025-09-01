From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 01 Sep 2025 18:59:25 +0000
Message-ID: <415184.rc2314473904@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2314473904
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +  optional-dependencies.snappy-15-knots = [ snappy-15-knots ];
> +
> +  env.SNAPPY_ALWAYS_BUILD_CYOPENGL = "True";
> +
> +  postInstall = ''
> +    cp -r freedesktop/share $out/
> +  '';
> +

```suggestion

  sphinxRoot = "doc_src";

  postInstallSphinx = ''
    ln -s ''${!outputDoc}/share/doc/$name/html $out/${python.sitePackages}/snappy/doc
  '';

```
Sorry for my earlier suggestion, I feel that this way of handling the documentation will give less friction.
For example, this avoids a warning during the `checkPhase`.
