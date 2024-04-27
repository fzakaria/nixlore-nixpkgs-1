From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Sat, 27 Apr 2024 21:26:57 +0000
Message-ID: <306644.rc1581909460@nixpkgs.nixlore.dev>
In-Reply-To: <306644.patch.5b10517e438a@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev> <306644.patch.5b10517e438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#discussion_r1581909460
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    cp -r $src/bin/ $out/
> +    cp -r $src/lib/ $out/
> +  '';
> +
> +  postBuild = ''

because this is postBuild. it gets run before install, install overwrites `$out/bin/junest`
