From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: init at 3.4.12
Date: Tue, 05 Dec 2023 18:47:07 +0000
Message-ID: <272255.rc1416140171@nixpkgs.nixlore.dev>
In-Reply-To: <272255.rc1416126756@nixpkgs.nixlore.dev>
References: <272255@nixpkgs.nixlore.dev> <272255.rc1416126756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272255#discussion_r1416140171
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/nh \
> +      --prefix PATH : ${lib.makeBinPath runtimeDeps} \
> +      ${lib.optionalString use-nom "--set-default NH_NOM 1"}
> +  '';
> +
> +  cargoHash = "sha256-1JcHgfwM3Gv7amyxGkwBI4sgWVlq4z02Pv6EkX/I4W0=";

Oops... you're right, sorry.
