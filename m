From: "yeoldegrove" <yeoldegrove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kleiner-brauhelfer-2: init at 2.6.2-unstable-2024-12-08
Date: Mon, 24 Mar 2025 00:20:44 +0000
Message-ID: <392432.rc2009311732@nixpkgs.nixlore.dev>
In-Reply-To: <392432.rc2009208337@nixpkgs.nixlore.dev>
References: <392432@nixpkgs.nixlore.dev> <392432.rc2009208337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392432#discussion_r2009311732
X-GitHub-Login: yeoldegrove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix b/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    extraInstallCommands =
> +      let
> +        appimageContents = appimageTools.extract { inherit pname version src; };
> +      in
> +      ''
> +        # Install XDG Desktop file and its icon
> +        install -Dm444 ${appimageContents}/usr/share/applications/${pname}.desktop -t $out/share/applications

removed `${pname}`  references
