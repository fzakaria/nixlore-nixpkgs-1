From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-web: init at 0.4.0-unstable-2025-04-22
Date: Sat, 26 Apr 2025 11:56:42 +0000
Message-ID: <401856.rc2061269616@nixpkgs.nixlore.dev>
In-Reply-To: <401856.rc2061117320@nixpkgs.nixlore.dev>
References: <401856@nixpkgs.nixlore.dev> <401856.rc2061117320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401856#discussion_r2061269616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  preBuild = ''
> +    cp -r ${finalAttrs.frontend} ./web/dist
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $GOPATH/bin/gomuks $out/bin/gomuks-web
> +  '';

It might be easier to understand if you mv in postInstall instead.
