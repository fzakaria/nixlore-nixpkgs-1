From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Thu, 18 Apr 2024 17:37:06 +0000
Message-ID: <304918.rc1571140479@nixpkgs.nixlore.dev>
In-Reply-To: <304918.r2008564191@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev> <304918.r2008564191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#discussion_r1571140479
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cope/default.nix b/pkgs/tools/misc/cope/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  buildInputs = with perlPackages; [ EnvPath FileShareDir IOPty IOStty ListMoreUtils RegexpCommon RegexpIPv6 ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    mv $out/lib/perl5/site_perl/${perl.version}/auto/share/dist/Cope/* $out/bin/
> +    rm -r $out/lib/perl5/site_perl/${perl.version}/auto

shouldn't the `perl` here come from `perlPackages`?
