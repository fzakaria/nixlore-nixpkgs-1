From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptakube: init at 1.11.10
Date: Thu, 26 Jun 2025 11:24:09 +0000
Message-ID: <407913.rc2168836747@nixpkgs.nixlore.dev>
In-Reply-To: <407913.patch.d9797a40c8f6@nixpkgs.nixlore.dev>
References: <407913@nixpkgs.nixlore.dev> <407913.patch.d9797a40c8f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407913#discussion_r2168836747
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aptakube/linux.nix b/pkgs/by-name/ap/aptakube/linux.nix
> @@ -0,0 +1,39 @@
> [...]
> +  unpackPhase = ''
> +    dpkg -X $src .
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r usr/share usr/bin $out
> +  '';

When overriding phases, please add `runHook preXXX` and `runHook postXXX` in each phase to keep overrideability.
