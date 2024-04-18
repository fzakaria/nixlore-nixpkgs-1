From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pandoc: init at 0.5.0
Date: Thu, 18 Apr 2024 05:44:37 +0000
Message-ID: <292105.rc1570019627@nixpkgs.nixlore.dev>
In-Reply-To: <292105.rc1569333429@nixpkgs.nixlore.dev>
References: <292105@nixpkgs.nixlore.dev> <292105.rc1569333429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292105#discussion_r1570019627
X-GitHub-Login: matthiasbeyer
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

As far as I know, you can add `pandoc` to `propagatedBuildInputs` to achieve what you want.
