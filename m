From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Mon, 02 Sep 2024 08:11:19 +0000
Message-ID: <321599.rc1740501105@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1740193773@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1740193773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1740501105
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    stdenv.cc.cc
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    tar -xf $src
> +    runHook postUnpack
> +  '';

I think that is true if you use [`fetchzip`](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-fetchzip) (which seems like the most appropriate fetcher to use).
