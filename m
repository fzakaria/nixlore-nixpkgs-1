From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfbview: init at 0.6.0
Date: Mon, 23 Jun 2025 09:57:51 +0000
Message-ID: <416645.rc2161206748@nixpkgs.nixlore.dev>
In-Reply-To: <416645.patch.7932f8092de5@nixpkgs.nixlore.dev>
References: <416645@nixpkgs.nixlore.dev> <416645.patch.7932f8092de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416645#discussion_r2161206748
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfbview/package.nix b/pkgs/by-name/jf/jfbview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    make DESTDIR=$out install
> +
> +    runHook postInstall
> +  '';

Not sure why cmake doesn't install it. `makeFlags = [ "DESTDIR=${placeholder "out"}" ];` should be enough. But we'd better figure out why it doesn't
