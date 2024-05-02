From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Thu, 02 May 2024 19:48:49 +0000
Message-ID: <308426.rc1588272604@nixpkgs.nixlore.dev>
In-Reply-To: <308426.rc1587877501@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev> <308426.rc1587877501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1588272604
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client-bin/generic.nix b/pkgs/applications/networking/nextcloud-client-bin/generic.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = lib.optionalString stdenv.isDarwin [
> +    p7zip
> +    libarchive
> +  ];
> +
> +  installPhase = lib.optionalString stdenv.isDarwin

> I figured it would be logical to keep it open for the future in case someone(Or even I) wants to add Linux support. Having seen derivations specifically made with Linux users in mind, I figured this more system agnostic approach would be beneficial in the long run

That's great, but as of now, according to the `meta`, this derivation can only be built on Darwin. So, these checks are just useless overhead at the moment. You or someone else can add them again once both are supported.
