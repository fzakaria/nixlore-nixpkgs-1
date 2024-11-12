From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Tue, 12 Nov 2024 15:40:39 +0000
Message-ID: <350552.rc1838327230@nixpkgs.nixlore.dev>
In-Reply-To: <350552.r2429969632@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev> <350552.r2429969632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1838327230
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    rm -rf resources/pnpm-lock.yaml
> +    rm -rf resources/README.md
> +    rm -rf resources/CODE_OF_CONDUCT.md
> +    rm -rf *.nix
> +    substituteInPlace resources/src/index.html \
> +      --replace-fail 'catalyst-default-distrib' 'catalyst-default-nixpkgs'
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \

Please avoid using pname here and elsewhere in the package.

#277994
