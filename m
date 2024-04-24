From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pandoc: init at 0.5.0
Date: Wed, 24 Apr 2024 22:59:48 +0000
Message-ID: <292105.rc1578611622@nixpkgs.nixlore.dev>
In-Reply-To: <292105.rc1569333429@nixpkgs.nixlore.dev>
References: <292105@nixpkgs.nixlore.dev> <292105.rc1569333429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292105#discussion_r1578611622
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cargoHash = "sha256-oBS2QWQJM4QrYJz37+mldAxI5XOVYMuOKqNiRgAGICs=";
> +
> +  postPatch = ''
> +    for pandocUser in src/{pandoc.rs,pandoc/renderer.rs}; do
> +      substituteInPlace $pandocUser \
> +        --replace-fail 'Command::new("pandoc")' 'Command::new("${pandoc}/bin/pandoc")'
> +    done
> +  '';

i believe `wrapProgram` is the typical way to solve this without manually patching source code.

the other advantage of `wrapProgram` is it will also allow suffixing to PATH, which is desirable so that if the user installed a different version of pandoc (eg. via their system package manager), that version will be used instead of the one in nixpkgs.
