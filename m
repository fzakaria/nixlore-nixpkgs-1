From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsd-finger: adopt and refactor
Date: Mon, 29 Jul 2024 16:33:25 +0000
Message-ID: <330877.rc1695529790@nixpkgs.nixlore.dev>
In-Reply-To: <330877.patch.70a9ac30edc1@nixpkgs.nixlore.dev>
References: <330877@nixpkgs.nixlore.dev> <330877.patch.70a9ac30edc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330877#discussion_r1695529790
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsd-finger/package.nix b/pkgs/by-name/bs/bsd-finger/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +        }
> +        .${buildProduct};
> +    in
> +    ''
> +      mkdir -p $out/${bindir} $out/man/${mandir}
> +    '';
> +
> +  postInstall = lib.optionals (buildProduct == "daemon") ''

Shouldn't be `lib.optionalString`?
