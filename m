From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Thu, 04 Apr 2024 17:03:10 +0000
Message-ID: <300917.rc1552094244@nixpkgs.nixlore.dev>
In-Reply-To: <300917.patch.96659af19707@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.patch.96659af19707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552094244
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -R .next/* $out
> +    cp -R public $out/standalone/
> +    cp -R .next/static $out/standalone/.next
> +
> +    ln -s /var/cache/crabfit $out/standalone/.next/cache

Interesting! This piece of knowledge should be encoded in a Nix derivation hook for Next projects IMHO at some point.
