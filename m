From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Thu, 19 Dec 2024 20:46:30 +0000
Message-ID: <360844.rc1893119775@nixpkgs.nixlore.dev>
In-Reply-To: <360844.patch.25569750ccc0@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev> <360844.patch.25569750ccc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#discussion_r1893119775
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    rm -rf .next/cache
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share
> +    cp -r -t $out/share .next node_modules dist config package.json overseerr-api.yml

I think we have to copy the `public` directory as well. I see in my testing all static resources return 404s.
