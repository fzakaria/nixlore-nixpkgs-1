From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pandoc: init at 0.5.0
Date: Wed, 17 Apr 2024 19:42:18 +0000
Message-ID: <292105.rc1569416516@nixpkgs.nixlore.dev>
In-Reply-To: <292105.rc1569333429@nixpkgs.nixlore.dev>
References: <292105@nixpkgs.nixlore.dev> <292105.rc1569333429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292105#discussion_r1569416516
X-GitHub-Login: liketechnik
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

I've added this, because mdbook-pandoc depends on pandoc being available at runtime. The tests also depend on pandoc being available.

I can of course remove this and add pandoc to `nativeCheckInputs`. Though that has the consequence, that a user installing only mdbook-pandoc, but not pandoc itself, would end up with a 'broken' mdbook-pandoc. 

This is the first time I'm packaging a program depending on other executables being in PATH at runtime, so this might also just be my expectations on how to do this being wrong.
