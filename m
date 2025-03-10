From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrescat: init at 1.0
Date: Mon, 10 Mar 2025 10:40:20 +0000
Message-ID: <388647.rc1987030882@nixpkgs.nixlore.dev>
In-Reply-To: <388647.patch.793f9b4cd011@nixpkgs.nixlore.dev>
References: <388647@nixpkgs.nixlore.dev> <388647.patch.793f9b4cd011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388647#discussion_r1987030882
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrescat/package.nix b/pkgs/by-name/xr/xrescat/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    make install DESTDIR=$out
> +    cp -r $out/usr/* $out/
> +  '';

The projet Makefile has an `install` target, which would be invoked by the default installPhase. You only need to set `PREFIX` variable to `${placeholder "out"}`
