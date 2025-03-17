From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Mon, 17 Mar 2025 18:21:48 +0000
Message-ID: <390723.rc1999378452@nixpkgs.nixlore.dev>
In-Reply-To: <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r1999378452
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edirect/package.nix b/pkgs/by-name/ed/edirect/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +      gunzip -c ${passthru.getBinary "xtract" altPlatform} > xtract.$altPlatform
> +      chmod +x xtract.$altPlatform
> +      gunzip -c ${passthru.getBinary "rchive" altPlatform} > rchive.$altPlatform
> +      chmod +x rchive.$altPlatform
> +      gunzip -c ${passthru.getBinary "transmute" altPlatform} > transmute.$altPlatform
> +      chmod +x transmute.$altPlatform
> +    ''}
> +  '';

This does not seems to build anything, maybe it should be moved to `installPhase` with `dontBuild = true;`?
